const std = @import("std");
const schema = @import("../schema.zig");
const TypeRef = @import("../registry.zig").TypeRef;

/// Iterate a qualified name without allocating scope ++ "." ++ name.
const Parts = struct {
    scope: std.mem.SplitIterator(u8, .scalar),
    name: std.mem.SplitIterator(u8, .scalar),
    in_scope: bool,

    fn init(scope: []const u8, name: []const u8) Parts {
        return .{
            .scope = std.mem.splitScalar(u8, scope, '.'),
            .name = std.mem.splitScalar(u8, name, '.'),
            .in_scope = scope.len != 0,
        };
    }

    fn next(self: *Parts) ?[]const u8 {
        if (self.in_scope) {
            if (self.scope.next()) |part| return part;
            self.in_scope = false;
        }
        return self.name.next();
    }
};

pub fn findInFile(file: *const schema.FileDescriptor, scope: []const u8, name: []const u8) ?TypeRef {
    var parts = Parts.init(scope, name);
    if (file.package.len != 0) {
        var package = std.mem.splitScalar(u8, file.package, '.');
        while (package.next()) |part| {
            if (!std.mem.eql(u8, parts.next() orelse return null, part)) return null;
        }
    }
    return findTypes(file.messages.items, file.enums.items, parts);
}

fn findTypes(messages: []const schema.MessageDescriptor, enums: []const schema.EnumDescriptor, input: Parts) ?TypeRef {
    var parts = input;
    const first = parts.next() orelse return null;
    var remaining = parts;
    const nested = remaining.next() != null;
    for (messages) |*message| {
        if (!std.mem.eql(u8, message.name, first)) continue;
        if (!nested) return .{ .message = message };
        return findTypes(message.messages.items, message.enums.items, parts);
    }
    if (!nested) for (enums) |*enumeration| {
        if (std.mem.eql(u8, enumeration.name, first)) return .{ .enumeration = enumeration };
    };
    return null;
}

const ContextResult = struct { found: bool = false, resolved: ?TypeRef = null };

/// Resolve relative names from the current message and its lexical ancestors.
/// Descriptor pointers identify the scope, so its textual length is irrelevant.
pub fn findInContext(file: *const schema.FileDescriptor, target: *const schema.MessageDescriptor, name: []const u8) ?TypeRef {
    return findContext(file.messages.items, target, name).resolved;
}

fn findContext(messages: []const schema.MessageDescriptor, target: *const schema.MessageDescriptor, name: []const u8) ContextResult {
    for (messages) |*message| {
        if (message == target) return .{ .found = true, .resolved = findTypes(message.messages.items, message.enums.items, Parts.init("", name)) };
        const child = findContext(message.messages.items, target, name);
        if (child.found) return .{
            .found = true,
            .resolved = child.resolved orelse findTypes(message.messages.items, message.enums.items, Parts.init("", name)),
        };
    }
    return .{};
}
