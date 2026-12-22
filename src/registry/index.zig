const std = @import("std");
const schema = @import("../schema.zig");
const TypeRef = @import("../registry.zig").TypeRef;

pub const Entry = struct { file: *const schema.FileDescriptor, value: TypeRef };

/// Optional frozen lookup tables. Descriptors must stay stable while indexed.
pub const Index = struct {
    allocator: std.mem.Allocator,
    files: std.StringHashMap(*const schema.FileDescriptor),
    types: std.StringHashMap(Entry),
    names: std.ArrayList([]u8) = .empty,

    pub fn init(allocator: std.mem.Allocator) Index {
        return .{ .allocator = allocator, .files = .init(allocator), .types = .init(allocator) };
    }

    pub fn deinit(self: *Index) void {
        self.files.deinit();
        self.types.deinit();
        for (self.names.items) |name| self.allocator.free(name);
        self.names.deinit(self.allocator);
    }

    pub fn addFile(self: *Index, file: *const schema.FileDescriptor) !void {
        try self.files.put(file.name, file);
        try self.addTypes(file, file.package, file.messages.items, file.enums.items);
    }

    fn addTypes(self: *Index, file: *const schema.FileDescriptor, prefix: []const u8, messages: []const schema.MessageDescriptor, enums: []const schema.EnumDescriptor) std.mem.Allocator.Error!void {
        for (messages) |*message| {
            const name = try self.addType(file, prefix, message.name, .{ .message = message });
            try self.addTypes(file, name, message.messages.items, message.enums.items);
        }
        for (enums) |*enumeration| _ = try self.addType(file, prefix, enumeration.name, .{ .enumeration = enumeration });
    }

    fn addType(self: *Index, file: *const schema.FileDescriptor, prefix: []const u8, leaf: []const u8, value: TypeRef) std.mem.Allocator.Error![]const u8 {
        const name = if (prefix.len == 0) try self.allocator.dupe(u8, leaf) else try std.fmt.allocPrint(self.allocator, "{s}.{s}", .{ prefix, leaf });
        self.names.append(self.allocator, name) catch |err| {
            self.allocator.free(name);
            return err;
        };
        try self.types.put(name, .{ .file = file, .value = value });
        return name;
    }
};
