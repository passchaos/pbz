#!/usr/bin/env python3
"""Run generated format contracts against independently compiled schemas."""

import argparse
from pathlib import Path
import shutil
import subprocess
import tempfile

ROOT = Path(__file__).resolve().parents[1]
TEST = r'''
const std = @import("std");
const a = @import("schema_a");
const b = @import("schema_b");
const Item = a.demo.Item;

test "format context rejects a different generated schema graph" {
    const allocator = std.testing.allocator;
    var context = try a.initFormatContext(allocator);
    defer context.deinit();
    const input = "{\"source\":7,\"destination\":9}";
    var own = try Item.jsonParseConformantWithOptions(allocator, input, .{ .format_context = &context });
    defer own.deinit(allocator);
    try std.testing.expectEqual(@as(i32, 7), own.source);
    try std.testing.expectEqual(@as(i32, 9), own.destination);
    try std.testing.expectError(error.SchemaMismatch, b.demo.Item.jsonParseConformantWithOptions(allocator, input, .{ .format_context = &context }));
    try std.testing.expectError(error.SchemaMismatch, b.demo.Item.parseTextConformantWithOptions(allocator, "source: 7", .{ .format_context = &context }));
}

test "generated map TextFormat enforces closing delimiters" {
    const allocator = std.testing.allocator;
    inline for (.{ "counts {\nkey: \"a\"\nvalue: 3\n}\n", "counts <\nkey: \"a\"\nvalue: 3\n>\n" }) |input| {
        var value = try Item.parseText(allocator, input);
        defer value.deinit(allocator);
        try std.testing.expectEqual(@as(i32, 3), value.counts.get("a").?);
    }
    try std.testing.expectError(error.UnexpectedEof, Item.parseText(allocator, "counts {\nkey: \"a\"\nvalue: 3\n"));
    try std.testing.expectError(error.UnexpectedToken, Item.parseText(allocator, "counts {\nkey: \"a\"\nvalue: 3\n>\n"));
    try std.testing.expectError(error.UnexpectedToken, Item.parseText(allocator, "counts <\nkey: \"a\"\nvalue: 3\n}\n"));
}

fn canonical(comptime Message: type, input: []const u8, expected: []const u8) !void {
    const allocator = std.testing.allocator;
    var value = try Message.jsonParse(allocator, input);
    defer value.deinit(allocator);
    const rendered = try value.jsonStringifyAlloc(allocator);
    defer allocator.free(rendered);
    try std.testing.expectEqualStrings(expected, rendered);
    const binary = try value.encode(allocator);
    defer allocator.free(binary);
    var decoded = try Message.decode(allocator, binary);
    defer decoded.deinit(allocator);
    const from_binary = try decoded.jsonStringifyAlloc(allocator);
    defer allocator.free(from_binary);
    try std.testing.expectEqualStrings(expected, from_binary);
    var conformant = try Message.jsonParseConformant(allocator, input);
    defer conformant.deinit(allocator);
    const canonical_json = try conformant.jsonStringifyAlloc(allocator);
    defer allocator.free(canonical_json);
    try std.testing.expectEqualStrings(expected, canonical_json);
}

test "generated top-level WKT JSON uses canonical scalar and container forms" {
    const imports = a.imports;
    const timestamp = imports.google_protobuf_timestamp_proto.google.protobuf.Timestamp;
    const duration = imports.google_protobuf_duration_proto.google.protobuf.Duration;
    const mask = imports.google_protobuf_field_mask_proto.google.protobuf.FieldMask;
    const wrappers = imports.google_protobuf_wrappers_proto.google.protobuf;
    const dynamic = imports.google_protobuf_struct_proto.google.protobuf;
    try canonical(timestamp, "\"1970-01-01T00:00:01Z\"", "\"1970-01-01T00:00:01Z\"");
    try canonical(duration, "\"1.500s\"", "\"1.500s\"");
    try canonical(mask, "\"fooBar,baz\"", "\"fooBar,baz\"");
    try canonical(imports.google_protobuf_empty_proto.google.protobuf.Empty, "{}", "{}");
    inline for (.{ wrappers.Int32Value, wrappers.UInt32Value, wrappers.FloatValue, wrappers.DoubleValue }) |Message|
        try canonical(Message, "7", "7");
    inline for (.{ wrappers.Int64Value, wrappers.UInt64Value }) |Message|
        try canonical(Message, "\"7\"", "\"7\"");
    try canonical(wrappers.BoolValue, "true", "true");
    try canonical(wrappers.StringValue, "\"hello\"", "\"hello\"");
    try canonical(wrappers.BytesValue, "\"aGk=\"", "\"aGk=\"");
    try canonical(wrappers.Int32Value, "null", "0");
    try canonical(dynamic.Struct, "{\"x\":true}", "{\"x\":true}");
    try canonical(dynamic.Value, "null", "null");
    try canonical(dynamic.Value, "\"hello\"", "\"hello\"");
    try canonical(dynamic.ListValue, "[true,null]", "[true,null]");
    const Any = imports.google_protobuf_any_proto.google.protobuf.Any;
    try canonical(Any, "{}", "{}");
    var context = try a.initFormatContext(std.testing.allocator);
    defer context.deinit();
    var any = try Any.jsonParseWithOptions(std.testing.allocator,
        "{\"@type\":\"type.googleapis.com/google.protobuf.Int32Value\",\"value\":7}",
        .{ .format_context = &context });
    defer any.deinit(std.testing.allocator);
    const any_json = try any.jsonStringifyAllocWithOptions(std.testing.allocator, .{ .format_context = &context });
    defer std.testing.allocator.free(any_json);
    try std.testing.expectEqualStrings("{\"@type\":\"type.googleapis.com/google.protobuf.Int32Value\",\"value\":7}", any_json);
}
'''


def main():
    args = argparse.ArgumentParser(description=__doc__)
    args.add_argument("--plugin", required=True)
    args.add_argument("--zig", required=True)
    args.add_argument("--protoc", default="protoc")
    options = args.parse_args()
    protoc = Path(shutil.which(options.protoc) or options.protoc).resolve()
    standard = protoc.parent.parent / "include"
    with tempfile.TemporaryDirectory(prefix="pbz-contracts-") as tmp:
        root = Path(tmp)
        for label, source_number, destination_number in (("a", 1, 2), ("b", 2, 1)):
            directory = root / label
            directory.mkdir()
            source = f'''syntax = "proto3"; package demo;
import "google/protobuf/timestamp.proto";
import "google/protobuf/any.proto";
import "google/protobuf/duration.proto";
import "google/protobuf/field_mask.proto";
import "google/protobuf/empty.proto";
import "google/protobuf/wrappers.proto";
import "google/protobuf/struct.proto";
message Item {{
  int32 source = {source_number};
  int32 destination = {destination_number};
  map<string, int32> counts = 3;
}}
'''
            (directory / "schema.proto").write_text(source)
            command = [str(protoc), f"--proto_path={directory}"]
            if standard.is_dir():
                command.append(f"--proto_path={standard}")
            command += [f"--plugin=protoc-gen-pbz={Path(options.plugin).resolve()}",
                        f"--pbz_out={directory}", "--pbz_opt=include_imports=true", "schema.proto"]
            subprocess.run(command, cwd=ROOT, check=True, capture_output=True)
        (root / "contracts.zig").write_text(TEST)
        subprocess.run([options.zig, "test", "--dep", "schema_a", "--dep", "schema_b",
                        f"-Mroot={root / 'contracts.zig'}", "--dep", "pbz",
                        f"-Mschema_a={root / 'a/schema.pb.zig'}", "--dep", "pbz",
                        f"-Mschema_b={root / 'b/schema.pb.zig'}", f"-Mpbz={ROOT / 'src/root.zig'}"],
                       cwd=ROOT, check=True)
    print("generated format contract smoke test passed")


if __name__ == "__main__":
    main()
