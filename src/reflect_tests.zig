const std = @import("std");
const parser = @import("parser.zig");
const schema = @import("schema.zig");
const registry_mod = @import("registry.zig");
const dynamic = @import("dynamic.zig");
const wire = @import("wire.zig");
const Reflection = @import("reflect.zig").Reflection;
const exerciseReflectionCleanup = @import("reflect/helpers.zig").exerciseReflectionCleanup;

test "reflection facade creates and edits dynamic messages" {
    const allocator = std.testing.allocator;
    var file = try parser.Parser.parse(allocator,
        \\syntax = "proto3";
        \\package demo;
        \\message Person {
        \\  int32 id = 1;
        \\  string name = 2;
        \\  repeated int32 score = 3;
        \\  map<string, int32> counts = 4;
        \\  oneof pick { bool active = 5; string label = 6; }
        \\  Child child = 7;
        \\  map<string, Child> children = 8;
        \\}
        \\message Child { string name = 1; }
        \\message Other { string name = 1; }
    );
    defer file.deinit();
    var reg = registry_mod.Registry.init(allocator);
    defer reg.deinit();
    try reg.addFile(&file);

    const refl = Reflection.init(allocator, &reg);
    const person_desc = try refl.message("demo.Person");
    const child_desc = try refl.message("demo.Child");
    const other_desc = try refl.message("demo.Other");
    var synthetic_map_entry = schema.MessageDescriptor{ .name = "CountsEntry", .map_entry = true };
    defer synthetic_map_entry.deinit(allocator);
    try std.testing.expect(refl.messageIsMapEntry(&synthetic_map_entry));
    try std.testing.expect(!refl.messageIsMapEntry(person_desc));
    var msg = try refl.newMessage("demo.Person");
    defer msg.deinit();

    try refl.setInt32(&msg, "id", 7);
    try refl.setString(&msg, "name", "Zig");
    try refl.addInt32(&msg, "score", 10);
    try refl.addInt32(&msg, "score", 20);
    try refl.putStringInt32MapEntry(&msg, "counts", "red", 1);
    try refl.setBool(&msg, "active", true);
    try std.testing.expectEqual(@as(i32, 7), try refl.getInt32(&msg, "id"));
    try std.testing.expectEqualStrings("Zig", try refl.getString(&msg, "name"));
    try std.testing.expectEqual(@as(usize, 2), try refl.repeatedLen(&msg, "score"));
    try std.testing.expectEqual(@as(i32, 20), (try refl.repeatedValue(&msg, "score", 1)).int32);
    try std.testing.expectEqualStrings("active", refl.whichOneof(&msg, "pick").?.name);

    const listed = try refl.listFields(&msg);
    defer allocator.free(listed);
    try std.testing.expectEqual(@as(usize, 5), listed.len);
    try std.testing.expectEqualStrings("id", listed[0].name);
    try std.testing.expectEqualStrings("name", listed[1].name);
    try std.testing.expectEqualStrings("score", listed[2].name);
    try std.testing.expectEqualStrings("counts", listed[3].name);
    try std.testing.expectEqualStrings("active", listed[4].name);

    // Reflection writes validate the dynamic value before mutating the message,
    // matching C++ Reflection's typed setters rather than allowing an invalid
    // FieldValue to linger until a later read or encode.
    try std.testing.expectError(error.TypeMismatch, refl.setInt32(&msg, "name", 99));
    try std.testing.expectEqualStrings("Zig", try refl.getString(&msg, "name"));
    try std.testing.expectError(error.TypeMismatch, refl.addString(&msg, "score", "bad"));
    try std.testing.expectEqual(@as(usize, 2), try refl.repeatedLen(&msg, "score"));
    try std.testing.expectError(error.TypeMismatch, refl.putMapEntryOwned(&msg, "counts", .{ .int32 = 1 }, .{ .int32 = 2 }));
    try std.testing.expectError(error.TypeMismatch, refl.putMapEntryOwned(&msg, "counts", .{ .string = try allocator.dupe(u8, "bad") }, .{ .string = try allocator.dupe(u8, "value") }));
    try std.testing.expectEqual(@as(usize, 1), msg.get("counts").?.values.items.len);

    const child = try allocator.create(dynamic.DynamicMessage);
    child.* = dynamic.DynamicMessage.init(allocator, child_desc);
    try refl.setString(child, "name", "child");
    try refl.set(&msg, try refl.fieldByName(person_desc, "child"), .{ .message = child });
    const other = try allocator.create(dynamic.DynamicMessage);
    other.* = dynamic.DynamicMessage.init(allocator, other_desc);
    try std.testing.expectError(error.TypeMismatch, refl.set(&msg, try refl.fieldByName(person_desc, "child"), .{ .message = other }));
    const still_child = (try refl.getField(&msg, "child")).?.values.items[0].message;
    try std.testing.expect(still_child.descriptor == child_desc);

    const child_entry = try allocator.create(dynamic.DynamicMessage);
    child_entry.* = dynamic.DynamicMessage.init(allocator, child_desc);
    try refl.setString(child_entry, "name", "map-child");
    try refl.putMapEntryOwned(&msg, "children", .{ .string = try allocator.dupe(u8, "ok") }, .{ .message = child_entry });
    try std.testing.expectError(error.TypeMismatch, refl.putMapEntryOwned(&msg, "children", .{ .string = try allocator.dupe(u8, "bad") }, .{ .int32 = 1 }));
    try std.testing.expectEqual(@as(usize, 1), msg.get("children").?.values.items.len);

    try std.testing.expectError(error.TypeMismatch, refl.setBytes(&msg, "label", "not-a-string"));
    try std.testing.expect(try refl.hasOneof(&msg, "pick"));
    try std.testing.expectEqualStrings("active", refl.whichOneof(&msg, "pick").?.name);

    try refl.setString(&msg, "label", "chosen");
    try std.testing.expectEqualStrings("label", refl.whichOneof(&msg, "pick").?.name);
    try std.testing.expectEqualStrings("chosen", try refl.getString(&msg, "label"));
    try std.testing.expectEqualStrings("pick", (try refl.oneofByName(msg.descriptor, "pick")).name);
    try std.testing.expect(try refl.clearOneof(&msg, "pick"));
    try std.testing.expect(!(try refl.hasOneof(&msg, "pick")));
    try std.testing.expect(refl.whichOneof(&msg, "pick") == null);
    try std.testing.expectError(error.MissingField, refl.getString(&msg, "label"));
    try std.testing.expect(!(try refl.clearOneof(&msg, "pick")));
    try std.testing.expectError(error.UnknownField, refl.hasOneof(&msg, "missing"));
    try std.testing.expectError(error.UnknownField, refl.clearOneof(&msg, "missing"));

    try refl.clearField(&msg, "name");
    try std.testing.expect(!(try refl.hasField(&msg, "name")));
}

test "reflection facade finds extension descriptors" {
    const allocator = std.testing.allocator;
    var file = try parser.Parser.parse(allocator,
        \\syntax = "proto2";
        \\package demo;
        \\message Host { extensions 100 to max; }
        \\extend Host { optional string note = 100; }
        \\message Scope { extend Host { optional int32 code = 101; } }
    );
    defer file.deinit();
    file.name = "extensions.proto";
    var reg = registry_mod.Registry.init(allocator);
    defer reg.deinit();
    try reg.addFile(&file);

    const refl = Reflection.init(allocator, &reg);
    const host_desc = try refl.message(".demo.Host");
    const note = try refl.extensionForMessage(host_desc, 100);
    try std.testing.expectEqual(@as(usize, 1), refl.fileExtensionCount(&file));
    try std.testing.expect(note == try refl.fileExtensionAt(&file, 0));
    try std.testing.expectEqual(@as(usize, 0), try refl.fileExtensionIndex(&file, note));
    try std.testing.expectError(error.UnknownField, refl.fileExtensionAt(&file, 9));
    try std.testing.expect(note == try refl.extension(".demo.Host", 100));
    try std.testing.expect(note == try refl.extensionByName(".demo.Host", ".demo.note"));
    try std.testing.expect(note == try refl.extensionByNameForMessage(host_desc, "note"));
    try std.testing.expectEqualStrings("extensions.proto", (try refl.fileOfExtension(note)).name);

    const code = try refl.extensionByNameForMessage(host_desc, ".demo.Scope.code");
    const scope_desc = try refl.message(".demo.Scope");
    try std.testing.expectEqual(@as(usize, 1), refl.messageExtensionCount(scope_desc));
    try std.testing.expect(code == try refl.messageExtensionAt(scope_desc, 0));
    try std.testing.expectEqual(@as(usize, 0), try refl.messageExtensionIndex(scope_desc, code));
    try std.testing.expectError(error.UnknownField, refl.messageExtensionAt(scope_desc, 9));
    try std.testing.expectEqual(@as(usize, 0), refl.messageExtensionCount(host_desc));
    try std.testing.expect(code == try refl.extensionForMessage(host_desc, 101));
    try std.testing.expectEqual(@as(wire.FieldNumber, 101), code.number);
    try std.testing.expectError(error.UnknownField, refl.extensionForMessage(host_desc, 102));
}

test "reflection exposes field edition defaults" {
    const allocator = std.testing.allocator;
    var file = schema.FileDescriptor.init(allocator);
    defer file.deinit();
    file.name = "edition-defaults.proto";
    file.setSyntax(.proto2);

    var host = schema.MessageDescriptor{ .name = "Host" };
    var field = schema.FieldDescriptor{ .name = "presence", .number = 1, .cardinality = .optional, .kind = .{ .scalar = .int32 } };
    try field.edition_defaults.append(allocator, .{ .edition = .legacy, .value = "EXPLICIT" });
    try field.edition_defaults.append(allocator, .{ .edition = .proto3, .value = "IMPLICIT" });
    try host.fields.append(allocator, field);
    try file.messages.append(allocator, host);

    var reg = registry_mod.Registry.init(allocator);
    defer reg.deinit();
    try reg.addFile(&file);

    const refl = Reflection.init(allocator, &reg);
    const desc = try refl.message(".Host");
    const presence = try refl.fieldByName(desc, "presence");
    try std.testing.expectEqual(@as(usize, 2), refl.fieldEditionDefaultCount(presence));
    const legacy_default = try refl.fieldEditionDefaultAt(presence, 0);
    try std.testing.expectEqual(@as(usize, 0), try refl.fieldEditionDefaultIndex(presence, legacy_default));
    try std.testing.expectEqual(schema.Edition.legacy, refl.fieldEditionDefaultEdition(legacy_default));
    try std.testing.expectEqualStrings("EXPLICIT", refl.fieldEditionDefaultValue(legacy_default));
    const proto3_default = try refl.fieldEditionDefaultAt(presence, 1);
    try std.testing.expectEqual(@as(usize, 1), try refl.fieldEditionDefaultIndex(presence, proto3_default));
    try std.testing.expectEqual(schema.Edition.proto3, refl.fieldEditionDefaultEdition(proto3_default));
    try std.testing.expectEqualStrings("IMPLICIT", refl.fieldEditionDefaultValue(proto3_default));
    try std.testing.expectError(error.UnknownField, refl.fieldEditionDefaultAt(presence, 2));
}

test "reflection facade resolves files and import chains" {
    const allocator = std.testing.allocator;
    var leaf = try parser.Parser.parse(allocator,
        \\syntax = "proto3";
        \\package demo.leaf;
        \\message User { int32 id = 1; }
    );
    defer leaf.deinit();
    leaf.name = "leaf.proto";
    var bridge = try parser.Parser.parse(allocator,
        \\syntax = "proto3";
        \\package demo.bridge;
        \\import public "leaf.proto";
        \\message Bridge {}
    );
    defer bridge.deinit();
    bridge.name = "bridge.proto";
    var app = try parser.Parser.parse(allocator,
        \\syntax = "proto3";
        \\package demo.app;
        \\import "bridge.proto";
        \\message App { demo.leaf.User user = 1; }
    );
    defer app.deinit();
    app.name = "app.proto";

    var reg = registry_mod.Registry.init(allocator);
    defer reg.deinit();
    try reg.addFile(&leaf);
    try reg.addFile(&bridge);
    try reg.addFile(&app);
    try reg.validateAllFileReferences();

    const refl = Reflection.init(allocator, &reg);
    const app_file = try refl.file("app.proto");
    const bridge_file = try refl.file("bridge.proto");
    const leaf_file = try refl.file("leaf.proto");
    try std.testing.expect(refl.fileCanSee(app_file, bridge_file));
    try std.testing.expect(refl.fileCanSee(app_file, leaf_file));
    try std.testing.expect(!refl.fileCanSee(leaf_file, app_file));

    const direct = refl.importChain(app_file, bridge_file).?;
    try std.testing.expectEqual(@as(usize, 1), refl.importChainLength(direct));
    try std.testing.expectEqualStrings("bridge.proto", try refl.importChainPathAt(direct, 0));

    const public_chain = (try refl.importChainByPath("app.proto", "leaf.proto")).?;
    try std.testing.expectEqual(@as(usize, 2), refl.importChainLength(public_chain));
    try std.testing.expectEqualStrings("bridge.proto", try refl.importChainPathAt(public_chain, 0));
    try std.testing.expectEqualStrings("leaf.proto", try refl.importChainPathAt(public_chain, 1));
    try std.testing.expectEqualStrings("leaf.proto", refl.importChainPaths(public_chain)[1]);
    try std.testing.expectError(error.UnknownFile, refl.importChainPathAt(public_chain, 2));
    try std.testing.expectEqual(@as(usize, 0), refl.importChainLength(refl.importChain(app_file, app_file).?));
    try std.testing.expectError(error.UnknownFile, refl.file("missing.proto"));
    try std.testing.expectError(error.UnknownFile, refl.importChainByPath("app.proto", "missing.proto"));
}

test "reflection facade cleans up allocation failures" {
    const allocator = std.testing.allocator;
    var file = try parser.Parser.parse(allocator,
        \\syntax = "proto3";
        \\package demo;
        \\message Person {
        \\  string name = 1;
        \\  repeated string tags = 2;
        \\  map<string, int32> counts = 3;
        \\}
    );
    defer file.deinit();
    var reg = registry_mod.Registry.init(allocator);
    defer reg.deinit();
    try reg.addFile(&file);

    try std.testing.checkAllAllocationFailures(allocator, exerciseReflectionCleanup, .{&reg});
}
