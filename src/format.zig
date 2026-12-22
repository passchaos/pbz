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
    const FileEntry = struct {
        descriptor: *const schema.FileDescriptor,
        source: *const GeneratedFile,
    };
    allocator: std.mem.Allocator,
    root: *const GeneratedFile,
    arena: ?*std.heap.ArenaAllocator = null,
    registry: registry_mod.Registry = undefined,
    nodes: std.AutoHashMapUnmanaged(*const GeneratedFile, *const schema.FileDescriptor) = .empty,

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
        var files: std.StringHashMapUnmanaged(FileEntry) = .empty;
        var nodes: std.AutoHashMapUnmanaged(*const GeneratedFile, *const schema.FileDescriptor) = .empty;
        try register(&registry, &files, &nodes, self.root);
        // Validation owns only scratch data. Keep its allocations outside the
        // descriptor arena so temporary names and tables are actually freed.
        var validation = registry;
        validation.allocator = self.allocator;
        try validation.validateLoadedFiles();
        try registry.prepareLookupIndex();
        self.registry = registry;
        self.nodes = nodes;
        self.arena = arena;
    }

    pub fn resolve(self: *Context, generated: *const GeneratedFile) !ResolvedFile {
        try self.prepare();
        const file = self.nodes.get(generated) orelse return error.SchemaMismatch;
        return .{ .file = file, .registry = &self.registry };
    }

    fn register(
        registry: *registry_mod.Registry,
        files: *std.StringHashMapUnmanaged(FileEntry),
        nodes: *std.AutoHashMapUnmanaged(*const GeneratedFile, *const schema.FileDescriptor),
        generated: *const GeneratedFile,
    ) !void {
        if (nodes.contains(generated)) return;
        const allocator = registry.allocator;
        const file = if (files.get(generated.name)) |existing| blk: {
            // Two imports can share a virtual filename only when they have
            // identical descriptors. Every graph edge is still visited.
            if (!std.mem.eql(u8, existing.source.descriptor_proto, generated.descriptor_proto))
                return error.SchemaMismatch;
            break :blk existing.descriptor;
        } else blk: {
            const decoded = try allocator.create(schema.FileDescriptor);
            decoded.* = try descriptor.decodeFileDescriptorProto(allocator, generated.descriptor_proto);
            if (!std.mem.eql(u8, generated.name, decoded.name)) return error.SchemaMismatch;
            try files.put(allocator, generated.name, .{ .descriptor = decoded, .source = generated });
            try registry.files.append(allocator, decoded);
            break :blk decoded;
        };
        try nodes.put(allocator, generated, file);
        for (generated.imports) |maybe_import| {
            if (maybe_import) |import| try register(registry, files, nodes, import);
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
        const expected = Message.descriptor(self.file) orelse return error.TypeMismatch;
        if (message.descriptor != expected) return error.TypeMismatch;
        var writer = wire.Writer.init(allocator);
        defer writer.deinit();
        try message.encodeWithRegistry(self.file, self.registry, &writer);
        return try Message.decodeOwned(allocator, writer.slice());
    }
};

test {
    _ = @import("format_tests.zig");
}
