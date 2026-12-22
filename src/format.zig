const std = @import("std");
const descriptor = @import("descriptor.zig");
const dynamic = @import("dynamic.zig");
const registry_mod = @import("registry.zig");
const schema = @import("schema.zig");
const wire = @import("wire.zig");

pub const JsonParseOptions = struct {
    ignore_unknown_fields: bool = false,
    format_context: ?*Context = null,
};

pub const JsonStringifyOptions = struct {
    enum_as_name: bool = true,
    preserve_proto_field_names: bool = false,
    always_print_primitive_fields: bool = false,
    format_context: ?*Context = null,
};

pub const TextParseOptions = struct {
    ignore_unknown_fields: bool = false,
    format_context: ?*Context = null,
};

/// Descriptor graph emitted by protoc-gen-pbz. Each module owns its bytes.
pub const GeneratedFile = struct {
    name: []const u8,
    descriptor_proto: []const u8,
    imports: []const ?*const GeneratedFile,
};

/// Owns decoded descriptors for a generated file and its imports. Preparation
/// is lazy so generated fast paths can use a call-local context without
/// allocating. A prepared context supports concurrent read-only use.
pub const Context = struct {
    allocator: std.mem.Allocator,
    root: *const GeneratedFile,
    arena: ?*std.heap.ArenaAllocator = null,
    registry: registry_mod.Registry = undefined,

    pub fn init(allocator: std.mem.Allocator, root: *const GeneratedFile) Context {
        return .{ .allocator = allocator, .root = root };
    }

    pub fn deinit(self: *Context) void {
        if (self.arena) |arena| {
            arena.deinit();
            self.allocator.destroy(arena);
        }
        self.* = undefined;
    }

    pub fn prepare(self: *Context) !void {
        if (self.arena != null) return;
        const arena = try self.allocator.create(std.heap.ArenaAllocator);
        errdefer self.allocator.destroy(arena);
        arena.* = .init(self.allocator);
        errdefer arena.deinit();

        var registry = registry_mod.Registry.init(arena.allocator());
        registry.enforce_symbol_visibility = false;
        try register(&registry, self.root);
        self.registry = registry;
        self.arena = arena;
    }

    pub fn resolve(self: *Context, generated: *const GeneratedFile) !ResolvedFile {
        try self.prepare();
        const file = self.registry.findFile(generated.name) orelse return error.UnknownFile;
        return .{ .file = file, .registry = &self.registry };
    }

    fn register(registry: *registry_mod.Registry, generated: *const GeneratedFile) !void {
        if (registry.findFile(generated.name) != null) return;
        const allocator = registry.allocator;
        const file = try allocator.create(schema.FileDescriptor);
        file.* = try descriptor.decodeFileDescriptorProto(allocator, generated.descriptor_proto);
        try registry.addFile(file);
        for (generated.imports) |maybe_import| {
            if (maybe_import) |import| try register(registry, import);
        }
    }
};

pub const ResolvedFile = struct {
    file: *const schema.FileDescriptor,
    registry: *const registry_mod.Registry,

    pub fn fromDynamic(
        self: ResolvedFile,
        comptime Message: type,
        allocator: std.mem.Allocator,
        message: *const dynamic.DynamicMessage,
    ) !Message {
        var writer = wire.Writer.init(allocator);
        defer writer.deinit();
        try message.encodeWithRegistry(self.file, self.registry, &writer);
        return try Message.decodeOwned(allocator, writer.slice());
    }
};
