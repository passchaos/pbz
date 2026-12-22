const std = @import("std");
const format = @import("format.zig");
const parser = @import("parser.zig");
const descriptor = @import("descriptor.zig");

fn encoded(allocator: std.mem.Allocator, source: []const u8) ![]u8 {
    var file = try parser.Parser.parse(allocator, source);
    defer file.deinit();
    return descriptor.encodeFileDescriptorProto(allocator, &file, "same.proto");
}

test "format rejects conflicting descriptors in one generated graph" {
    const allocator = std.testing.allocator;
    const first = try encoded(allocator, "syntax = \"proto3\"; message Item { int32 a = 1; }");
    defer allocator.free(first);
    const second = try encoded(allocator, "syntax = \"proto3\"; message Item { int32 b = 1; }");
    defer allocator.free(second);
    const imported = format.GeneratedFile{ .name = "same.proto", .descriptor_proto = second, .imports = &.{} };
    const root = format.GeneratedFile{ .name = "same.proto", .descriptor_proto = first, .imports = &.{&imported} };
    var context = format.Context.init(allocator, &root);
    defer context.deinit();
    try std.testing.expectError(error.SchemaMismatch, context.prepare());
    try std.testing.expect(context.arena == null);
}

fn prepareContext(allocator: std.mem.Allocator, root: *const format.GeneratedFile) !void {
    var context = format.Context.init(allocator, root);
    defer context.deinit();
    try context.prepare();
    const resolved = try context.resolve(root);
    try std.testing.expect(resolved.registry.findMessage("Item", null) != null);
}

test "format prepares atomically across allocation failures" {
    const allocator = std.testing.allocator;
    const bytes = try encoded(allocator, "syntax = \"proto3\"; message Item { int32 a = 1; }");
    defer allocator.free(bytes);
    const root = format.GeneratedFile{ .name = "same.proto", .descriptor_proto = bytes, .imports = &.{} };
    try std.testing.checkAllAllocationFailures(allocator, prepareContext, .{&root});
}
