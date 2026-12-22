const std = @import("std");
const pbz = @import("pbz");

pub const proto_package = "demo.mapkeys";
pub const proto_syntax = "proto3";
const pbz_generated_file = @This();

/// Serialized google.protobuf.FileDescriptorProto for this generated file.
/// Use decodeFileDescriptor() to build registry/reflection metadata.
pub const file_descriptor_proto = [_]u8{
    0x0a, 0x0e, 0x6d, 0x61, 0x70, 0x5f, 0x6b, 0x65, 0x79, 0x73, 0x2e, 0x70,
    0x72, 0x6f, 0x74, 0x6f, 0x12, 0x0c, 0x64, 0x65, 0x6d, 0x6f, 0x2e, 0x6d,
    0x61, 0x70, 0x6b, 0x65, 0x79, 0x73, 0x22, 0xd9, 0x03, 0x0a, 0x07, 0x4d,
    0x61, 0x70, 0x4b, 0x65, 0x79, 0x73, 0x12, 0x37, 0x0a, 0x06, 0x62, 0x79,
    0x5f, 0x69, 0x6e, 0x74, 0x18, 0x01, 0x20, 0x03, 0x28, 0x0b, 0x32, 0x20,
    0x2e, 0x64, 0x65, 0x6d, 0x6f, 0x2e, 0x6d, 0x61, 0x70, 0x6b, 0x65, 0x79,
    0x73, 0x2e, 0x4d, 0x61, 0x70, 0x4b, 0x65, 0x79, 0x73, 0x2e, 0x42, 0x79,
    0x49, 0x6e, 0x74, 0x45, 0x6e, 0x74, 0x72, 0x79, 0x52, 0x05, 0x62, 0x79,
    0x49, 0x6e, 0x74, 0x12, 0x3a, 0x0a, 0x07, 0x62, 0x79, 0x5f, 0x62, 0x6f,
    0x6f, 0x6c, 0x18, 0x02, 0x20, 0x03, 0x28, 0x0b, 0x32, 0x21, 0x2e, 0x64,
    0x65, 0x6d, 0x6f, 0x2e, 0x6d, 0x61, 0x70, 0x6b, 0x65, 0x79, 0x73, 0x2e,
    0x4d, 0x61, 0x70, 0x4b, 0x65, 0x79, 0x73, 0x2e, 0x42, 0x79, 0x42, 0x6f,
    0x6f, 0x6c, 0x45, 0x6e, 0x74, 0x72, 0x79, 0x52, 0x06, 0x62, 0x79, 0x42,
    0x6f, 0x6f, 0x6c, 0x12, 0x37, 0x0a, 0x06, 0x62, 0x79, 0x5f, 0x69, 0x36,
    0x34, 0x18, 0x03, 0x20, 0x03, 0x28, 0x0b, 0x32, 0x20, 0x2e, 0x64, 0x65,
    0x6d, 0x6f, 0x2e, 0x6d, 0x61, 0x70, 0x6b, 0x65, 0x79, 0x73, 0x2e, 0x4d,
    0x61, 0x70, 0x4b, 0x65, 0x79, 0x73, 0x2e, 0x42, 0x79, 0x49, 0x36, 0x34,
    0x45, 0x6e, 0x74, 0x72, 0x79, 0x52, 0x05, 0x62, 0x79, 0x49, 0x36, 0x34,
    0x12, 0x37, 0x0a, 0x06, 0x62, 0x79, 0x5f, 0x75, 0x36, 0x34, 0x18, 0x04,
    0x20, 0x03, 0x28, 0x0b, 0x32, 0x20, 0x2e, 0x64, 0x65, 0x6d, 0x6f, 0x2e,
    0x6d, 0x61, 0x70, 0x6b, 0x65, 0x79, 0x73, 0x2e, 0x4d, 0x61, 0x70, 0x4b,
    0x65, 0x79, 0x73, 0x2e, 0x42, 0x79, 0x55, 0x36, 0x34, 0x45, 0x6e, 0x74,
    0x72, 0x79, 0x52, 0x05, 0x62, 0x79, 0x55, 0x36, 0x34, 0x1a, 0x38, 0x0a,
    0x0a, 0x42, 0x79, 0x49, 0x6e, 0x74, 0x45, 0x6e, 0x74, 0x72, 0x79, 0x12,
    0x10, 0x0a, 0x03, 0x6b, 0x65, 0x79, 0x18, 0x01, 0x20, 0x01, 0x28, 0x05,
    0x52, 0x03, 0x6b, 0x65, 0x79, 0x12, 0x14, 0x0a, 0x05, 0x76, 0x61, 0x6c,
    0x75, 0x65, 0x18, 0x02, 0x20, 0x01, 0x28, 0x09, 0x52, 0x05, 0x76, 0x61,
    0x6c, 0x75, 0x65, 0x3a, 0x02, 0x38, 0x01, 0x1a, 0x39, 0x0a, 0x0b, 0x42,
    0x79, 0x42, 0x6f, 0x6f, 0x6c, 0x45, 0x6e, 0x74, 0x72, 0x79, 0x12, 0x10,
    0x0a, 0x03, 0x6b, 0x65, 0x79, 0x18, 0x01, 0x20, 0x01, 0x28, 0x08, 0x52,
    0x03, 0x6b, 0x65, 0x79, 0x12, 0x14, 0x0a, 0x05, 0x76, 0x61, 0x6c, 0x75,
    0x65, 0x18, 0x02, 0x20, 0x01, 0x28, 0x05, 0x52, 0x05, 0x76, 0x61, 0x6c,
    0x75, 0x65, 0x3a, 0x02, 0x38, 0x01, 0x1a, 0x38, 0x0a, 0x0a, 0x42, 0x79,
    0x49, 0x36, 0x34, 0x45, 0x6e, 0x74, 0x72, 0x79, 0x12, 0x10, 0x0a, 0x03,
    0x6b, 0x65, 0x79, 0x18, 0x01, 0x20, 0x01, 0x28, 0x03, 0x52, 0x03, 0x6b,
    0x65, 0x79, 0x12, 0x14, 0x0a, 0x05, 0x76, 0x61, 0x6c, 0x75, 0x65, 0x18,
    0x02, 0x20, 0x01, 0x28, 0x09, 0x52, 0x05, 0x76, 0x61, 0x6c, 0x75, 0x65,
    0x3a, 0x02, 0x38, 0x01, 0x1a, 0x38, 0x0a, 0x0a, 0x42, 0x79, 0x55, 0x36,
    0x34, 0x45, 0x6e, 0x74, 0x72, 0x79, 0x12, 0x10, 0x0a, 0x03, 0x6b, 0x65,
    0x79, 0x18, 0x01, 0x20, 0x01, 0x28, 0x04, 0x52, 0x03, 0x6b, 0x65, 0x79,
    0x12, 0x14, 0x0a, 0x05, 0x76, 0x61, 0x6c, 0x75, 0x65, 0x18, 0x02, 0x20,
    0x01, 0x28, 0x09, 0x52, 0x05, 0x76, 0x61, 0x6c, 0x75, 0x65, 0x3a, 0x02,
    0x38, 0x01, 0x62, 0x06, 0x70, 0x72, 0x6f, 0x74, 0x6f, 0x33,
};
/// Decode the embedded FileDescriptorProto. The caller owns the result and
/// must call deinit() on it.
pub fn decodeFileDescriptor(allocator: std.mem.Allocator) !pbz.schema.FileDescriptor {
    return pbz.decodeFileDescriptorProto(allocator, &file_descriptor_proto);
}

pub const pbz_format_file: pbz.format.GeneratedFile = .{
    .name = "map_keys.proto",
    .descriptor_proto = &file_descriptor_proto,
    .imports = &.{
    },
};

/// Prepare the descriptors for reuse across JSON and TextFormat operations.
/// The caller owns the context and must call deinit().
pub fn initFormatContext(allocator: std.mem.Allocator) !pbz.format.Context {
    var context = pbz.format.Context.init(allocator, &pbz_format_file);
    try context.prepare();
    return context;
}

pub const demo = struct {
    pub const mapkeys = struct {
        pub const MapKeys = struct {
            pub const by_int_number = 1;
            pub const by_bool_number = 2;
            pub const by_i64_number = 3;
            pub const by_u64_number = 4;

            pub const by_int_field = struct {
                pub const number = 1;
                pub const name = "by_int";
                pub const json_name = "byInt";
                pub const cardinality = "repeated";
                pub const kind = "map";
                pub const type_name = "";
                pub const zig_type = "by_intMap";
                pub const has_type_ref = false;
                pub const type_ref = void;
                pub const has_enum_ref = false;
                pub const enum_ref = void;
                pub const has_presence = false;
                pub const default_value = "";
                pub const is_packed = false;
                pub const map_key = "int32";
                pub const map_value_kind = "string";
                pub const map_value_type_name = "string";
                pub const map_value_has_type_ref = false;
                pub const map_value_type_ref = void;
                pub const map_value_has_enum_ref = false;
                pub const map_value_enum_ref = void;
            };
            pub const by_bool_field = struct {
                pub const number = 2;
                pub const name = "by_bool";
                pub const json_name = "byBool";
                pub const cardinality = "repeated";
                pub const kind = "map";
                pub const type_name = "";
                pub const zig_type = "by_boolMap";
                pub const has_type_ref = false;
                pub const type_ref = void;
                pub const has_enum_ref = false;
                pub const enum_ref = void;
                pub const has_presence = false;
                pub const default_value = "";
                pub const is_packed = false;
                pub const map_key = "bool";
                pub const map_value_kind = "int32";
                pub const map_value_type_name = "int32";
                pub const map_value_has_type_ref = false;
                pub const map_value_type_ref = void;
                pub const map_value_has_enum_ref = false;
                pub const map_value_enum_ref = void;
            };
            pub const by_i64_field = struct {
                pub const number = 3;
                pub const name = "by_i64";
                pub const json_name = "byI64";
                pub const cardinality = "repeated";
                pub const kind = "map";
                pub const type_name = "";
                pub const zig_type = "by_i64Map";
                pub const has_type_ref = false;
                pub const type_ref = void;
                pub const has_enum_ref = false;
                pub const enum_ref = void;
                pub const has_presence = false;
                pub const default_value = "";
                pub const is_packed = false;
                pub const map_key = "int64";
                pub const map_value_kind = "string";
                pub const map_value_type_name = "string";
                pub const map_value_has_type_ref = false;
                pub const map_value_type_ref = void;
                pub const map_value_has_enum_ref = false;
                pub const map_value_enum_ref = void;
            };
            pub const by_u64_field = struct {
                pub const number = 4;
                pub const name = "by_u64";
                pub const json_name = "byU64";
                pub const cardinality = "repeated";
                pub const kind = "map";
                pub const type_name = "";
                pub const zig_type = "by_u64Map";
                pub const has_type_ref = false;
                pub const type_ref = void;
                pub const has_enum_ref = false;
                pub const enum_ref = void;
                pub const has_presence = false;
                pub const default_value = "";
                pub const is_packed = false;
                pub const map_key = "uint64";
                pub const map_value_kind = "string";
                pub const map_value_type_name = "string";
                pub const map_value_has_type_ref = false;
                pub const map_value_type_ref = void;
                pub const map_value_has_enum_ref = false;
                pub const map_value_enum_ref = void;
            };

            /// Look up this message's descriptor in a decoded file descriptor.
            pub fn descriptor(file: *const pbz.schema.FileDescriptor) ?*const pbz.schema.MessageDescriptor {
                return file.findMessageDeep(".demo.mapkeys.MapKeys");
            }

            /// Convert to a dynamic message via the wire format for reflection workflows.
            pub fn toDynamic(self: @This(), allocator: std.mem.Allocator, file: *const pbz.schema.FileDescriptor) !pbz.DynamicMessage {
                const message_descriptor = @This().descriptor(file) orelse return error.TypeMismatch;
                var writer = pbz.Writer.init(allocator);
                defer writer.deinit();
                try self.writeTo(&writer);
                var message = pbz.DynamicMessage.init(allocator, message_descriptor);
                errdefer message.deinit();
                try message.decode(file, writer.slice());
                return message;
            }

            /// Build from a dynamic message via the wire format. `file` must be the
            /// same decoded descriptor used to create `message`.
            pub fn fromDynamic(allocator: std.mem.Allocator, file: *const pbz.schema.FileDescriptor, message: *const pbz.DynamicMessage) !@This() {
                const message_descriptor = @This().descriptor(file) orelse return error.TypeMismatch;
                if (message.descriptor != message_descriptor) return error.TypeMismatch;
                var writer = pbz.Writer.init(allocator);
                defer writer.deinit();
                try message.encode(file, &writer);
                return try @This().decodeOwned(allocator, writer.slice());
            }

            /// Full TextFormat parser backed by the dynamic parser. parseText falls
            /// back to this parser when the fast line-oriented path cannot parse.
            pub fn parseTextConformant(allocator: std.mem.Allocator, text: []const u8) !@This() {
                return try @This().parseTextConformantWithOptions(allocator, text, .{});
            }

            /// Full JSON parser backed by the dynamic parser.
            pub fn jsonParseConformant(allocator: std.mem.Allocator, text: []const u8) !@This() {
                return try @This().jsonParseConformantWithOptions(allocator, text, .{});
            }

            pub fn jsonParseConformantWithOptions(allocator: std.mem.Allocator, text: []const u8, options: @This().JsonParseOptions) !@This() {
                var local_context = pbz.format.Context.init(allocator, &pbz_format_file);
                defer local_context.deinit();
                const format = try (options.format_context orelse &local_context).resolve(&pbz_format_file);
                const message_descriptor = @This().descriptor(format.file) orelse return error.TypeMismatch;
                var dynamic = try pbz.json.parseAllocWithRegistry(allocator, format.file, format.registry, message_descriptor, text, .{ .ignore_unknown_fields = options.ignore_unknown_fields });
                defer dynamic.deinit();
                return try format.fromDynamic(@This(), allocator, &dynamic);
            }

            pub const by_intMap = std.AutoArrayHashMapUnmanaged(i32, []const u8);

            pub const by_intEntry = struct {
                key: i32 = 0,
                value: []const u8 = "",
            };

            fn appendOrReplaceMapEntry_by_int(allocator: std.mem.Allocator, list: *std.ArrayList(by_intEntry), entry: by_intEntry) !void {
                for (list.items) |*existing| {
                    if (existing.key == entry.key) { existing.* = entry; return; }
                }
                try list.append(allocator, entry);
            }

            fn putMapEntry_by_int(allocator: std.mem.Allocator, map: *by_intMap, entry: by_intEntry) !void {
                const result = try map.getOrPut(allocator, entry.key);
                result.value_ptr.* = entry.value;
            }

            fn deinitMap_by_int(allocator: std.mem.Allocator, map: *by_intMap) void {
                map.deinit(allocator);
                map.* = .empty;
            }

            pub const by_boolMap = std.AutoArrayHashMapUnmanaged(bool, i32);

            pub const by_boolEntry = struct {
                key: bool = false,
                value: i32 = 0,
            };

            fn appendOrReplaceMapEntry_by_bool(allocator: std.mem.Allocator, list: *std.ArrayList(by_boolEntry), entry: by_boolEntry) !void {
                for (list.items) |*existing| {
                    if (existing.key == entry.key) { existing.* = entry; return; }
                }
                try list.append(allocator, entry);
            }

            fn putMapEntry_by_bool(allocator: std.mem.Allocator, map: *by_boolMap, entry: by_boolEntry) !void {
                const result = try map.getOrPut(allocator, entry.key);
                result.value_ptr.* = entry.value;
            }

            fn deinitMap_by_bool(allocator: std.mem.Allocator, map: *by_boolMap) void {
                map.deinit(allocator);
                map.* = .empty;
            }

            pub const by_i64Map = std.AutoArrayHashMapUnmanaged(i64, []const u8);

            pub const by_i64Entry = struct {
                key: i64 = 0,
                value: []const u8 = "",
            };

            fn appendOrReplaceMapEntry_by_i64(allocator: std.mem.Allocator, list: *std.ArrayList(by_i64Entry), entry: by_i64Entry) !void {
                for (list.items) |*existing| {
                    if (existing.key == entry.key) { existing.* = entry; return; }
                }
                try list.append(allocator, entry);
            }

            fn putMapEntry_by_i64(allocator: std.mem.Allocator, map: *by_i64Map, entry: by_i64Entry) !void {
                const result = try map.getOrPut(allocator, entry.key);
                result.value_ptr.* = entry.value;
            }

            fn deinitMap_by_i64(allocator: std.mem.Allocator, map: *by_i64Map) void {
                map.deinit(allocator);
                map.* = .empty;
            }

            pub const by_u64Map = std.AutoArrayHashMapUnmanaged(u64, []const u8);

            pub const by_u64Entry = struct {
                key: u64 = 0,
                value: []const u8 = "",
            };

            fn appendOrReplaceMapEntry_by_u64(allocator: std.mem.Allocator, list: *std.ArrayList(by_u64Entry), entry: by_u64Entry) !void {
                for (list.items) |*existing| {
                    if (existing.key == entry.key) { existing.* = entry; return; }
                }
                try list.append(allocator, entry);
            }

            fn putMapEntry_by_u64(allocator: std.mem.Allocator, map: *by_u64Map, entry: by_u64Entry) !void {
                const result = try map.getOrPut(allocator, entry.key);
                result.value_ptr.* = entry.value;
            }

            fn deinitMap_by_u64(allocator: std.mem.Allocator, map: *by_u64Map) void {
                map.deinit(allocator);
                map.* = .empty;
            }

            by_int: by_intMap = .empty,
            by_bool: by_boolMap = .empty,
            by_i64: by_i64Map = .empty,
            by_u64: by_u64Map = .empty,
            _json_arena: ?*std.heap.ArenaAllocator = null,
            _unknown_fields: []const []const u8 = &.{},

            pub fn init() @This() {
                return .{};
            }

            pub fn deinit(self: *@This(), allocator: std.mem.Allocator) void {
                @This().deinitMap_by_int(allocator, &self.by_int);
                @This().deinitMap_by_bool(allocator, &self.by_bool);
                @This().deinitMap_by_i64(allocator, &self.by_i64);
                @This().deinitMap_by_u64(allocator, &self.by_u64);
                pbz.wire.freeRawFields(allocator, self._unknown_fields);
                if (self._json_arena) |arena| { const child_allocator = arena.child_allocator; arena.deinit(); child_allocator.destroy(arena); }
                self.* = undefined;
            }

            /// Release owned storage and reset to the protobuf default value.
            pub fn clear(self: *@This(), allocator: std.mem.Allocator) void {
                self.deinit(allocator);
                self.* = @This().init();
            }

            pub fn cloneOwned(self: @This(), allocator: std.mem.Allocator) anyerror!@This() {
                var out = @This().init();
                errdefer out.deinit(allocator);
                const owned_allocator = try out._pbzOwnedAllocator(allocator);
                if (self.by_int.count() != 0) {
                    try out.by_int.ensureUnusedCapacity(allocator, self.by_int.count());
                    var map_it = self.by_int.iterator();
                    while (map_it.next()) |entry| out.by_int.putAssumeCapacityNoClobber(entry.key_ptr.*, try owned_allocator.dupe(u8, entry.value_ptr.*));
                }
                if (self.by_bool.count() != 0) {
                    try out.by_bool.ensureUnusedCapacity(allocator, self.by_bool.count());
                    var map_it = self.by_bool.iterator();
                    while (map_it.next()) |entry| out.by_bool.putAssumeCapacityNoClobber(entry.key_ptr.*, entry.value_ptr.*);
                }
                if (self.by_i64.count() != 0) {
                    try out.by_i64.ensureUnusedCapacity(allocator, self.by_i64.count());
                    var map_it = self.by_i64.iterator();
                    while (map_it.next()) |entry| out.by_i64.putAssumeCapacityNoClobber(entry.key_ptr.*, try owned_allocator.dupe(u8, entry.value_ptr.*));
                }
                if (self.by_u64.count() != 0) {
                    try out.by_u64.ensureUnusedCapacity(allocator, self.by_u64.count());
                    var map_it = self.by_u64.iterator();
                    while (map_it.next()) |entry| out.by_u64.putAssumeCapacityNoClobber(entry.key_ptr.*, try owned_allocator.dupe(u8, entry.value_ptr.*));
                }
                out._unknown_fields = try pbz.wire.cloneRawFields(allocator, self._unknown_fields);
                return out;
            }

            /// Take ownership of borrowed string/bytes payloads after decode.
            /// Owned payloads, including nested message payloads, live in this message's arena.
            pub fn adoptOwned(self: *@This(), allocator: std.mem.Allocator) anyerror!void {
                const _pbz_owned_allocator = try self._pbzOwnedAllocator(allocator);
                try self.adoptOwnedInto(allocator, _pbz_owned_allocator);
            }
            pub fn adoptOwnedInto(self: *@This(), allocator: std.mem.Allocator, _pbz_owned_allocator: std.mem.Allocator) anyerror!void {
                _ = &self;
                _ = &allocator;
                _ = &_pbz_owned_allocator;
                var _pbz_owned_total: usize = 0;
                var by_int_owned_total_it = self.by_int.iterator();
                while (by_int_owned_total_it.next()) |entry| {
                    _pbz_owned_total += entry.value_ptr.*.len;
                }
                var by_i64_owned_total_it = self.by_i64.iterator();
                while (by_i64_owned_total_it.next()) |entry| {
                    _pbz_owned_total += entry.value_ptr.*.len;
                }
                var by_u64_owned_total_it = self.by_u64.iterator();
                while (by_u64_owned_total_it.next()) |entry| {
                    _pbz_owned_total += entry.value_ptr.*.len;
                }
                var _pbz_owned_block = pbz.wire.OwnedBlock.init(if (_pbz_owned_total == 0) &.{} else try _pbz_owned_allocator.alloc(u8, _pbz_owned_total));
                var by_int_map_it = self.by_int.iterator();
                while (by_int_map_it.next()) |entry| {
                    entry.value_ptr.* = _pbz_owned_block.take(entry.value_ptr.*);
                }
                var by_i64_map_it = self.by_i64.iterator();
                while (by_i64_map_it.next()) |entry| {
                    entry.value_ptr.* = _pbz_owned_block.take(entry.value_ptr.*);
                }
                var by_u64_map_it = self.by_u64.iterator();
                while (by_u64_map_it.next()) |entry| {
                    entry.value_ptr.* = _pbz_owned_block.take(entry.value_ptr.*);
                }
            }

            fn _pbzOwnedAllocator(self: *@This(), allocator: std.mem.Allocator) !std.mem.Allocator {
                if (self._json_arena == null) {
                    const arena = try allocator.create(std.heap.ArenaAllocator);
                    errdefer allocator.destroy(arena);
                    arena.* = std.heap.ArenaAllocator.init(allocator);
                    self._json_arena = arena;
                }
                return self._json_arena.?.allocator();
            }

            pub fn unknownFieldCount(self: @This()) usize {
                return self._unknown_fields.len;
            }

            pub fn unknownFields(self: @This()) []const []const u8 {
                return self._unknown_fields;
            }

            pub fn unknownFieldCountByNumber(self: @This(), number: pbz.FieldNumber) !usize {
                return pbz.wire.rawFieldCountByNumberAssumeValid(self._unknown_fields, number);
            }

            pub fn hasUnknownFieldNumber(self: @This(), number: pbz.FieldNumber) !bool {
                return pbz.wire.rawFieldHasNumberAssumeValid(self._unknown_fields, number);
            }

            pub fn unknownFieldNumbersAlloc(self: @This(), allocator: std.mem.Allocator) ![]pbz.FieldNumber {
                return try pbz.wire.rawFieldNumbersAlloc(allocator, self._unknown_fields);
            }

            pub fn unknownFieldNumberRunsAlloc(self: @This(), allocator: std.mem.Allocator) ![]pbz.wire.RawFieldNumberRun {
                return try pbz.wire.rawFieldNumberRunsAlloc(allocator, self._unknown_fields);
            }

            pub fn unknownFieldsByNumberAlloc(self: @This(), allocator: std.mem.Allocator, number: pbz.FieldNumber) ![]const []const u8 {
                return try pbz.wire.rawFieldsByNumberAllocAssumeValid(allocator, self._unknown_fields, number);
            }

            pub fn appendUnknownRaw(self: *@This(), allocator: std.mem.Allocator, raw: []const u8) !void {
                try pbz.wire.appendRawFieldClone(allocator, &self._unknown_fields, raw);
            }

            pub fn clearUnknownFieldsByNumber(self: *@This(), allocator: std.mem.Allocator, number: pbz.FieldNumber) !void {
                try pbz.wire.clearRawFieldsByNumber(allocator, &self._unknown_fields, number);
            }

            pub fn clearUnknownFields(self: *@This(), allocator: std.mem.Allocator) void {
                pbz.wire.clearRawFields(allocator, &self._unknown_fields);
            }



            // no same-file extension accessors

            /// Merge other into self. String/bytes payloads, raw message payloads,
            /// and map keys/values are deep-copied, so other remains independently valid.
            pub fn mergeFrom(self: *@This(), allocator: std.mem.Allocator, other: @This()) anyerror!void {
                const _pbz_owned_allocator = try self._pbzOwnedAllocator(allocator);
                const by_int_other_count = other.by_int.count();
                if (by_int_other_count != 0) {
                    try self.by_int.ensureUnusedCapacity(allocator, by_int_other_count);
                    var other_it = other.by_int.iterator();
                    while (other_it.next()) |entry| {
                        const key = entry.key_ptr.*;
                        const value = try pbz.wire.dupeBytes(_pbz_owned_allocator,entry.value_ptr.*);
                        const result = self.by_int.getOrPutAssumeCapacity(key);
                        result.value_ptr.* = value;
                    }
                }
                const by_bool_other_count = other.by_bool.count();
                if (by_bool_other_count != 0) {
                    try self.by_bool.ensureUnusedCapacity(allocator, by_bool_other_count);
                    var other_it = other.by_bool.iterator();
                    while (other_it.next()) |entry| {
                        const key = entry.key_ptr.*;
                        const value = entry.value_ptr.*;
                        const result = self.by_bool.getOrPutAssumeCapacity(key);
                        result.value_ptr.* = value;
                    }
                }
                const by_i64_other_count = other.by_i64.count();
                if (by_i64_other_count != 0) {
                    try self.by_i64.ensureUnusedCapacity(allocator, by_i64_other_count);
                    var other_it = other.by_i64.iterator();
                    while (other_it.next()) |entry| {
                        const key = entry.key_ptr.*;
                        const value = try pbz.wire.dupeBytes(_pbz_owned_allocator,entry.value_ptr.*);
                        const result = self.by_i64.getOrPutAssumeCapacity(key);
                        result.value_ptr.* = value;
                    }
                }
                const by_u64_other_count = other.by_u64.count();
                if (by_u64_other_count != 0) {
                    try self.by_u64.ensureUnusedCapacity(allocator, by_u64_other_count);
                    var other_it = other.by_u64.iterator();
                    while (other_it.next()) |entry| {
                        const key = entry.key_ptr.*;
                        const value = try pbz.wire.dupeBytes(_pbz_owned_allocator,entry.value_ptr.*);
                        const result = self.by_u64.getOrPutAssumeCapacity(key);
                        result.value_ptr.* = value;
                    }
                }
                try pbz.wire.appendRawFieldsClone(allocator, &self._unknown_fields, other._unknown_fields);
            }

            pub fn encodedSize(self: @This()) usize {
                var size: usize = 0;
                { var map_it = self.by_int.iterator(); while (map_it.next()) |entry| {
                    const key = entry.key_ptr.*; const value = entry.value_ptr.*;
                    const entry_len = 1 + pbz.wire.encodedVarintSize(@as(u64, @bitCast(@as(i64, key)))) + 1 + pbz.wire.encodedVarintSize(value.len) + value.len;
                    size += 1 + pbz.wire.encodedVarintSize(entry_len) + entry_len;
                } }
                { var map_it = self.by_bool.iterator(); while (map_it.next()) |entry| {
                    const key = entry.key_ptr.*; const value = entry.value_ptr.*;
                    const entry_len = 1 + (if (key) @as(usize, 1) else @as(usize, 1)) + 1 + pbz.wire.encodedVarintSize(@as(u64, @bitCast(@as(i64, value))));
                    size += 1 + pbz.wire.encodedVarintSize(entry_len) + entry_len;
                } }
                { var map_it = self.by_i64.iterator(); while (map_it.next()) |entry| {
                    const key = entry.key_ptr.*; const value = entry.value_ptr.*;
                    const entry_len = 1 + pbz.wire.encodedVarintSize(@as(u64, @bitCast(key))) + 1 + pbz.wire.encodedVarintSize(value.len) + value.len;
                    size += 1 + pbz.wire.encodedVarintSize(entry_len) + entry_len;
                } }
                { var map_it = self.by_u64.iterator(); while (map_it.next()) |entry| {
                    const key = entry.key_ptr.*; const value = entry.value_ptr.*;
                    const entry_len = 1 + pbz.wire.encodedVarintSize(key) + 1 + pbz.wire.encodedVarintSize(value.len) + value.len;
                    size += 1 + pbz.wire.encodedVarintSize(entry_len) + entry_len;
                } }
                for (self._unknown_fields) |raw| size += raw.len;
                return size;
            }

            pub fn writeTo(self: @This(), w: *pbz.Writer) anyerror!void {
                { var map_it = self.by_int.iterator(); while (map_it.next()) |map_entry| {
                    const entry = by_intEntry{ .key = map_entry.key_ptr.*, .value = map_entry.value_ptr.* };
                    if (!pbz.validateUtf8(entry.value)) return error.InvalidUtf8;
                    const entry_len = 1 + pbz.wire.encodedVarintSize(@as(u64, @bitCast(@as(i64, entry.key)))) + 1 + pbz.wire.encodedVarintSize(entry.value.len) + entry.value.len;
                    try w.writeTag(1, .length_delimited);
                    try w.writeVarint(entry_len);
                    try w.writeInt32(1, entry.key);
                    try w.writeString(2, entry.value);
                } }
                { var map_it = self.by_bool.iterator(); while (map_it.next()) |map_entry| {
                    const entry = by_boolEntry{ .key = map_entry.key_ptr.*, .value = map_entry.value_ptr.* };
                    const entry_len = 1 + (if (entry.key) @as(usize, 1) else @as(usize, 1)) + 1 + pbz.wire.encodedVarintSize(@as(u64, @bitCast(@as(i64, entry.value))));
                    try w.writeTag(2, .length_delimited);
                    try w.writeVarint(entry_len);
                    try w.writeBool(1, entry.key);
                    try w.writeInt32(2, entry.value);
                } }
                { var map_it = self.by_i64.iterator(); while (map_it.next()) |map_entry| {
                    const entry = by_i64Entry{ .key = map_entry.key_ptr.*, .value = map_entry.value_ptr.* };
                    if (!pbz.validateUtf8(entry.value)) return error.InvalidUtf8;
                    const entry_len = 1 + pbz.wire.encodedVarintSize(@as(u64, @bitCast(entry.key))) + 1 + pbz.wire.encodedVarintSize(entry.value.len) + entry.value.len;
                    try w.writeTag(3, .length_delimited);
                    try w.writeVarint(entry_len);
                    try w.writeInt64(1, entry.key);
                    try w.writeString(2, entry.value);
                } }
                { var map_it = self.by_u64.iterator(); while (map_it.next()) |map_entry| {
                    const entry = by_u64Entry{ .key = map_entry.key_ptr.*, .value = map_entry.value_ptr.* };
                    if (!pbz.validateUtf8(entry.value)) return error.InvalidUtf8;
                    const entry_len = 1 + pbz.wire.encodedVarintSize(entry.key) + 1 + pbz.wire.encodedVarintSize(entry.value.len) + entry.value.len;
                    try w.writeTag(4, .length_delimited);
                    try w.writeVarint(entry_len);
                    try w.writeUInt64(1, entry.key);
                    try w.writeString(2, entry.value);
                } }
                for (self._unknown_fields) |raw| try w.appendSlice(raw);
            }

            pub fn writeToAssumeCapacity(self: @This(), w: *pbz.Writer) anyerror!void {
                { var map_it = self.by_int.iterator(); while (map_it.next()) |map_entry| {
                    const entry = by_intEntry{ .key = map_entry.key_ptr.*, .value = map_entry.value_ptr.* };
                    if (!pbz.validateUtf8(entry.value)) return error.InvalidUtf8;
                    const entry_len = 1 + pbz.wire.encodedVarintSize(@as(u64, @bitCast(@as(i64, entry.key)))) + 1 + pbz.wire.encodedVarintSize(entry.value.len) + entry.value.len;
                    w.writeTagAssumeCapacity(1, .length_delimited);
                    w.writeVarintAssumeCapacity(entry_len);
                    w.writeInt32AssumeCapacity(1, entry.key);
                    w.writeStringAssumeCapacity(2, entry.value);
                } }
                { var map_it = self.by_bool.iterator(); while (map_it.next()) |map_entry| {
                    const entry = by_boolEntry{ .key = map_entry.key_ptr.*, .value = map_entry.value_ptr.* };
                    const entry_len = 1 + (if (entry.key) @as(usize, 1) else @as(usize, 1)) + 1 + pbz.wire.encodedVarintSize(@as(u64, @bitCast(@as(i64, entry.value))));
                    w.writeTagAssumeCapacity(2, .length_delimited);
                    w.writeVarintAssumeCapacity(entry_len);
                    w.writeBoolAssumeCapacity(1, entry.key);
                    w.writeInt32AssumeCapacity(2, entry.value);
                } }
                { var map_it = self.by_i64.iterator(); while (map_it.next()) |map_entry| {
                    const entry = by_i64Entry{ .key = map_entry.key_ptr.*, .value = map_entry.value_ptr.* };
                    if (!pbz.validateUtf8(entry.value)) return error.InvalidUtf8;
                    const entry_len = 1 + pbz.wire.encodedVarintSize(@as(u64, @bitCast(entry.key))) + 1 + pbz.wire.encodedVarintSize(entry.value.len) + entry.value.len;
                    w.writeTagAssumeCapacity(3, .length_delimited);
                    w.writeVarintAssumeCapacity(entry_len);
                    w.writeInt64AssumeCapacity(1, entry.key);
                    w.writeStringAssumeCapacity(2, entry.value);
                } }
                { var map_it = self.by_u64.iterator(); while (map_it.next()) |map_entry| {
                    const entry = by_u64Entry{ .key = map_entry.key_ptr.*, .value = map_entry.value_ptr.* };
                    if (!pbz.validateUtf8(entry.value)) return error.InvalidUtf8;
                    const entry_len = 1 + pbz.wire.encodedVarintSize(entry.key) + 1 + pbz.wire.encodedVarintSize(entry.value.len) + entry.value.len;
                    w.writeTagAssumeCapacity(4, .length_delimited);
                    w.writeVarintAssumeCapacity(entry_len);
                    w.writeUInt64AssumeCapacity(1, entry.key);
                    w.writeStringAssumeCapacity(2, entry.value);
                } }
                for (self._unknown_fields) |raw| w.appendSliceAssumeCapacity(raw);
            }

            pub fn encode(self: @This(), allocator: std.mem.Allocator) ![]u8 {
                var w = pbz.Writer.init(allocator);
                errdefer w.deinit();
                try w.bytes.ensureTotalCapacity(allocator, self.encodedSize());
                try self.writeToAssumeCapacity(&w);
                return try w.toOwnedSlice();
            }

            pub fn encodeInto(self: @This(), buffer: []u8) ![]u8 {
                const size = self.encodedSize();
                if (buffer.len < size) return error.NoSpaceLeft;
                var w = pbz.Writer.initBuffer(std.heap.page_allocator, buffer[0..size]);
                try self.writeToAssumeCapacity(&w);
                return buffer[0..w.slice().len];
            }

            pub fn encodeIntoAssumeCapacity(self: @This(), buffer: []u8) ![]u8 {
                var index: usize = 0;
                { var map_it = self.by_int.iterator(); while (map_it.next()) |map_entry| {
                    const key = map_entry.key_ptr.*; const value = map_entry.value_ptr.*;
                    if (!pbz.validateUtf8(value)) return error.InvalidUtf8;
                    const entry_len = 1 + pbz.wire.encodedVarintSize(@as(u64, @bitCast(@as(i64, key)))) + 1 + pbz.wire.encodedVarintSize(value.len) + value.len;
                    buffer[index] = 10; index += 1;
                    pbz.wire.writeVarintToSlice(buffer, &index, entry_len);
                    buffer[index] = 8; index += 1; pbz.wire.writeDirectScalarVarintToSlice(buffer, &index, @as(u64, @bitCast(@as(i64, key))));
                    buffer[index] = 18; index += 1; pbz.wire.writeVarintToSlice(buffer, &index, value.len); pbz.wire.copyBytes(buffer[index..][0..value.len], value); index += value.len;
                } }
                { var map_it = self.by_bool.iterator(); while (map_it.next()) |map_entry| {
                    const key = map_entry.key_ptr.*; const value = map_entry.value_ptr.*;
                    const entry_len = 1 + (if (key) @as(usize, 1) else @as(usize, 1)) + 1 + pbz.wire.encodedVarintSize(@as(u64, @bitCast(@as(i64, value))));
                    buffer[index] = 18; index += 1;
                    pbz.wire.writeVarintToSlice(buffer, &index, entry_len);
                    buffer[index] = 8; index += 1; buffer[index] = if (key) 1 else 0; index += 1;
                    buffer[index] = 16; index += 1; pbz.wire.writeDirectScalarVarintToSlice(buffer, &index, @as(u64, @bitCast(@as(i64, value))));
                } }
                { var map_it = self.by_i64.iterator(); while (map_it.next()) |map_entry| {
                    const key = map_entry.key_ptr.*; const value = map_entry.value_ptr.*;
                    if (!pbz.validateUtf8(value)) return error.InvalidUtf8;
                    const entry_len = 1 + pbz.wire.encodedVarintSize(@as(u64, @bitCast(key))) + 1 + pbz.wire.encodedVarintSize(value.len) + value.len;
                    buffer[index] = 26; index += 1;
                    pbz.wire.writeVarintToSlice(buffer, &index, entry_len);
                    buffer[index] = 8; index += 1; pbz.wire.writeDirectScalarVarintToSlice(buffer, &index, @as(u64, @bitCast(key)));
                    buffer[index] = 18; index += 1; pbz.wire.writeVarintToSlice(buffer, &index, value.len); pbz.wire.copyBytes(buffer[index..][0..value.len], value); index += value.len;
                } }
                { var map_it = self.by_u64.iterator(); while (map_it.next()) |map_entry| {
                    const key = map_entry.key_ptr.*; const value = map_entry.value_ptr.*;
                    if (!pbz.validateUtf8(value)) return error.InvalidUtf8;
                    const entry_len = 1 + pbz.wire.encodedVarintSize(key) + 1 + pbz.wire.encodedVarintSize(value.len) + value.len;
                    buffer[index] = 34; index += 1;
                    pbz.wire.writeVarintToSlice(buffer, &index, entry_len);
                    buffer[index] = 8; index += 1; pbz.wire.writeDirectScalarVarintToSlice(buffer, &index, key);
                    buffer[index] = 18; index += 1; pbz.wire.writeVarintToSlice(buffer, &index, value.len); pbz.wire.copyBytes(buffer[index..][0..value.len], value); index += value.len;
                } }
                for (self._unknown_fields) |raw| { @memcpy(buffer[index..][0..raw.len], raw); index += raw.len; }
                return buffer[0..index];
            }

            /// Like encodeIntoAssumeCapacity, but skips UTF-8 validation. The caller
            /// must guarantee that all string fields contain valid UTF-8.
            pub fn encodeIntoAssumeCapacityTrustedUtf8(self: @This(), buffer: []u8) ![]u8 {
                var index: usize = 0;
                { var map_it = self.by_int.iterator(); while (map_it.next()) |map_entry| {
                    const key = map_entry.key_ptr.*; const value = map_entry.value_ptr.*;
                    const entry_len = 1 + pbz.wire.encodedVarintSize(@as(u64, @bitCast(@as(i64, key)))) + 1 + pbz.wire.encodedVarintSize(value.len) + value.len;
                    buffer[index] = 10; index += 1;
                    pbz.wire.writeVarintToSlice(buffer, &index, entry_len);
                    buffer[index] = 8; index += 1; pbz.wire.writeDirectScalarVarintToSlice(buffer, &index, @as(u64, @bitCast(@as(i64, key))));
                    buffer[index] = 18; index += 1; pbz.wire.writeVarintToSlice(buffer, &index, value.len); pbz.wire.copyBytes(buffer[index..][0..value.len], value); index += value.len;
                } }
                { var map_it = self.by_bool.iterator(); while (map_it.next()) |map_entry| {
                    const key = map_entry.key_ptr.*; const value = map_entry.value_ptr.*;
                    const entry_len = 1 + (if (key) @as(usize, 1) else @as(usize, 1)) + 1 + pbz.wire.encodedVarintSize(@as(u64, @bitCast(@as(i64, value))));
                    buffer[index] = 18; index += 1;
                    pbz.wire.writeVarintToSlice(buffer, &index, entry_len);
                    buffer[index] = 8; index += 1; buffer[index] = if (key) 1 else 0; index += 1;
                    buffer[index] = 16; index += 1; pbz.wire.writeDirectScalarVarintToSlice(buffer, &index, @as(u64, @bitCast(@as(i64, value))));
                } }
                { var map_it = self.by_i64.iterator(); while (map_it.next()) |map_entry| {
                    const key = map_entry.key_ptr.*; const value = map_entry.value_ptr.*;
                    const entry_len = 1 + pbz.wire.encodedVarintSize(@as(u64, @bitCast(key))) + 1 + pbz.wire.encodedVarintSize(value.len) + value.len;
                    buffer[index] = 26; index += 1;
                    pbz.wire.writeVarintToSlice(buffer, &index, entry_len);
                    buffer[index] = 8; index += 1; pbz.wire.writeDirectScalarVarintToSlice(buffer, &index, @as(u64, @bitCast(key)));
                    buffer[index] = 18; index += 1; pbz.wire.writeVarintToSlice(buffer, &index, value.len); pbz.wire.copyBytes(buffer[index..][0..value.len], value); index += value.len;
                } }
                { var map_it = self.by_u64.iterator(); while (map_it.next()) |map_entry| {
                    const key = map_entry.key_ptr.*; const value = map_entry.value_ptr.*;
                    const entry_len = 1 + pbz.wire.encodedVarintSize(key) + 1 + pbz.wire.encodedVarintSize(value.len) + value.len;
                    buffer[index] = 34; index += 1;
                    pbz.wire.writeVarintToSlice(buffer, &index, entry_len);
                    buffer[index] = 8; index += 1; pbz.wire.writeDirectScalarVarintToSlice(buffer, &index, key);
                    buffer[index] = 18; index += 1; pbz.wire.writeVarintToSlice(buffer, &index, value.len); pbz.wire.copyBytes(buffer[index..][0..value.len], value); index += value.len;
                } }
                for (self._unknown_fields) |raw| { @memcpy(buffer[index..][0..raw.len], raw); index += raw.len; }
                return buffer[0..index];
            }

            pub fn writeDeterministicTo(self: @This(), allocator: std.mem.Allocator, w: *pbz.Writer) anyerror!void {
                if (self.by_int.count() != 0) {
                    const insertion_sort_limit: usize = 32;
                    const stack_entry_count: usize = @max(insertion_sort_limit, (32 * 1024) / @max(@sizeOf(by_intEntry), 1));
                    var stack_entries: [stack_entry_count]by_intEntry = undefined;
                    const use_stack_entries = self.by_int.count() <= stack_entries.len;
                    const entries = if (use_stack_entries) blk: { var map_it = self.by_int.iterator(); var i: usize = 0; while (map_it.next()) |entry| : (i += 1) stack_entries[i] = .{ .key = entry.key_ptr.*, .value = entry.value_ptr.* }; break :blk stack_entries[0..self.by_int.count()]; } else blk: { const owned = try allocator.alloc(by_intEntry, self.by_int.count()); var map_it = self.by_int.iterator(); var i: usize = 0; while (map_it.next()) |entry| : (i += 1) owned[i] = .{ .key = entry.key_ptr.*, .value = entry.value_ptr.* }; break :blk owned; };
                    defer if (!use_stack_entries) allocator.free(entries);
                    if (entries.len <= insertion_sort_limit) {
                        var sort_i: usize = 1;
                        while (sort_i < entries.len) : (sort_i += 1) {
                            const item = entries[sort_i];
                            var sort_j = sort_i;
                            while (sort_j > 0 and item.key < entries[sort_j - 1].key) : (sort_j -= 1) entries[sort_j] = entries[sort_j - 1];
                            entries[sort_j] = item;
                        }
                    } else {
                        const entries_already_sorted = sorted: {
                            var check_i: usize = 1;
                            while (check_i < entries.len) : (check_i += 1) {
                                if (entries[check_i].key < entries[check_i - 1].key) break :sorted false;
                            }
                            break :sorted true;
                        };
                        if (!entries_already_sorted) {
                            std.mem.sort(by_intEntry, entries, {}, struct { fn lessThan(_: void, a: by_intEntry, b: by_intEntry) bool { return a.key < b.key; } }.lessThan);
                        }
                    }
                    for (entries) |entry| {
                        if (!pbz.validateUtf8(entry.value)) return error.InvalidUtf8;
                        const entry_len = 1 + pbz.wire.encodedVarintSize(@as(u64, @bitCast(@as(i64, entry.key)))) + 1 + pbz.wire.encodedVarintSize(entry.value.len) + entry.value.len;
                        try w.writeTag(1, .length_delimited);
                        try w.writeVarint(entry_len);
                        try w.writeInt32(1, entry.key);
                        try w.writeString(2, entry.value);
                    }
                }
                if (self.by_bool.count() != 0) {
                    const insertion_sort_limit: usize = 32;
                    const stack_entry_count: usize = @max(insertion_sort_limit, (32 * 1024) / @max(@sizeOf(by_boolEntry), 1));
                    var stack_entries: [stack_entry_count]by_boolEntry = undefined;
                    const use_stack_entries = self.by_bool.count() <= stack_entries.len;
                    const entries = if (use_stack_entries) blk: { var map_it = self.by_bool.iterator(); var i: usize = 0; while (map_it.next()) |entry| : (i += 1) stack_entries[i] = .{ .key = entry.key_ptr.*, .value = entry.value_ptr.* }; break :blk stack_entries[0..self.by_bool.count()]; } else blk: { const owned = try allocator.alloc(by_boolEntry, self.by_bool.count()); var map_it = self.by_bool.iterator(); var i: usize = 0; while (map_it.next()) |entry| : (i += 1) owned[i] = .{ .key = entry.key_ptr.*, .value = entry.value_ptr.* }; break :blk owned; };
                    defer if (!use_stack_entries) allocator.free(entries);
                    if (entries.len <= insertion_sort_limit) {
                        var sort_i: usize = 1;
                        while (sort_i < entries.len) : (sort_i += 1) {
                            const item = entries[sort_i];
                            var sort_j = sort_i;
                            while (sort_j > 0 and !item.key and entries[sort_j - 1].key) : (sort_j -= 1) entries[sort_j] = entries[sort_j - 1];
                            entries[sort_j] = item;
                        }
                    } else {
                        const entries_already_sorted = sorted: {
                            var check_i: usize = 1;
                            while (check_i < entries.len) : (check_i += 1) {
                                if (!entries[check_i].key and entries[check_i - 1].key) break :sorted false;
                            }
                            break :sorted true;
                        };
                        if (!entries_already_sorted) {
                            std.mem.sort(by_boolEntry, entries, {}, struct { fn lessThan(_: void, a: by_boolEntry, b: by_boolEntry) bool { return !a.key and b.key; } }.lessThan);
                        }
                    }
                    for (entries) |entry| {
                        const entry_len = 1 + (if (entry.key) @as(usize, 1) else @as(usize, 1)) + 1 + pbz.wire.encodedVarintSize(@as(u64, @bitCast(@as(i64, entry.value))));
                        try w.writeTag(2, .length_delimited);
                        try w.writeVarint(entry_len);
                        try w.writeBool(1, entry.key);
                        try w.writeInt32(2, entry.value);
                    }
                }
                if (self.by_i64.count() != 0) {
                    const insertion_sort_limit: usize = 32;
                    const stack_entry_count: usize = @max(insertion_sort_limit, (32 * 1024) / @max(@sizeOf(by_i64Entry), 1));
                    var stack_entries: [stack_entry_count]by_i64Entry = undefined;
                    const use_stack_entries = self.by_i64.count() <= stack_entries.len;
                    const entries = if (use_stack_entries) blk: { var map_it = self.by_i64.iterator(); var i: usize = 0; while (map_it.next()) |entry| : (i += 1) stack_entries[i] = .{ .key = entry.key_ptr.*, .value = entry.value_ptr.* }; break :blk stack_entries[0..self.by_i64.count()]; } else blk: { const owned = try allocator.alloc(by_i64Entry, self.by_i64.count()); var map_it = self.by_i64.iterator(); var i: usize = 0; while (map_it.next()) |entry| : (i += 1) owned[i] = .{ .key = entry.key_ptr.*, .value = entry.value_ptr.* }; break :blk owned; };
                    defer if (!use_stack_entries) allocator.free(entries);
                    if (entries.len <= insertion_sort_limit) {
                        var sort_i: usize = 1;
                        while (sort_i < entries.len) : (sort_i += 1) {
                            const item = entries[sort_i];
                            var sort_j = sort_i;
                            while (sort_j > 0 and item.key < entries[sort_j - 1].key) : (sort_j -= 1) entries[sort_j] = entries[sort_j - 1];
                            entries[sort_j] = item;
                        }
                    } else {
                        const entries_already_sorted = sorted: {
                            var check_i: usize = 1;
                            while (check_i < entries.len) : (check_i += 1) {
                                if (entries[check_i].key < entries[check_i - 1].key) break :sorted false;
                            }
                            break :sorted true;
                        };
                        if (!entries_already_sorted) {
                            std.mem.sort(by_i64Entry, entries, {}, struct { fn lessThan(_: void, a: by_i64Entry, b: by_i64Entry) bool { return a.key < b.key; } }.lessThan);
                        }
                    }
                    for (entries) |entry| {
                        if (!pbz.validateUtf8(entry.value)) return error.InvalidUtf8;
                        const entry_len = 1 + pbz.wire.encodedVarintSize(@as(u64, @bitCast(entry.key))) + 1 + pbz.wire.encodedVarintSize(entry.value.len) + entry.value.len;
                        try w.writeTag(3, .length_delimited);
                        try w.writeVarint(entry_len);
                        try w.writeInt64(1, entry.key);
                        try w.writeString(2, entry.value);
                    }
                }
                if (self.by_u64.count() != 0) {
                    const insertion_sort_limit: usize = 32;
                    const stack_entry_count: usize = @max(insertion_sort_limit, (32 * 1024) / @max(@sizeOf(by_u64Entry), 1));
                    var stack_entries: [stack_entry_count]by_u64Entry = undefined;
                    const use_stack_entries = self.by_u64.count() <= stack_entries.len;
                    const entries = if (use_stack_entries) blk: { var map_it = self.by_u64.iterator(); var i: usize = 0; while (map_it.next()) |entry| : (i += 1) stack_entries[i] = .{ .key = entry.key_ptr.*, .value = entry.value_ptr.* }; break :blk stack_entries[0..self.by_u64.count()]; } else blk: { const owned = try allocator.alloc(by_u64Entry, self.by_u64.count()); var map_it = self.by_u64.iterator(); var i: usize = 0; while (map_it.next()) |entry| : (i += 1) owned[i] = .{ .key = entry.key_ptr.*, .value = entry.value_ptr.* }; break :blk owned; };
                    defer if (!use_stack_entries) allocator.free(entries);
                    if (entries.len <= insertion_sort_limit) {
                        var sort_i: usize = 1;
                        while (sort_i < entries.len) : (sort_i += 1) {
                            const item = entries[sort_i];
                            var sort_j = sort_i;
                            while (sort_j > 0 and item.key < entries[sort_j - 1].key) : (sort_j -= 1) entries[sort_j] = entries[sort_j - 1];
                            entries[sort_j] = item;
                        }
                    } else {
                        const entries_already_sorted = sorted: {
                            var check_i: usize = 1;
                            while (check_i < entries.len) : (check_i += 1) {
                                if (entries[check_i].key < entries[check_i - 1].key) break :sorted false;
                            }
                            break :sorted true;
                        };
                        if (!entries_already_sorted) {
                            std.mem.sort(by_u64Entry, entries, {}, struct { fn lessThan(_: void, a: by_u64Entry, b: by_u64Entry) bool { return a.key < b.key; } }.lessThan);
                        }
                    }
                    for (entries) |entry| {
                        if (!pbz.validateUtf8(entry.value)) return error.InvalidUtf8;
                        const entry_len = 1 + pbz.wire.encodedVarintSize(entry.key) + 1 + pbz.wire.encodedVarintSize(entry.value.len) + entry.value.len;
                        try w.writeTag(4, .length_delimited);
                        try w.writeVarint(entry_len);
                        try w.writeUInt64(1, entry.key);
                        try w.writeString(2, entry.value);
                    }
                }
                try pbz.wire.writeRawFieldsDeterministic(allocator, self._unknown_fields, w);
            }

            pub fn writeDeterministicToAssumeCapacity(self: @This(), allocator: std.mem.Allocator, w: *pbz.Writer) anyerror!void {
                if (self.by_int.count() != 0) {
                    const insertion_sort_limit: usize = 32;
                    const stack_entry_count: usize = @max(insertion_sort_limit, (32 * 1024) / @max(@sizeOf(by_intEntry), 1));
                    var stack_entries: [stack_entry_count]by_intEntry = undefined;
                    const use_stack_entries = self.by_int.count() <= stack_entries.len;
                    const entries = if (use_stack_entries) blk: { var map_it = self.by_int.iterator(); var i: usize = 0; while (map_it.next()) |entry| : (i += 1) stack_entries[i] = .{ .key = entry.key_ptr.*, .value = entry.value_ptr.* }; break :blk stack_entries[0..self.by_int.count()]; } else blk: { const owned = try allocator.alloc(by_intEntry, self.by_int.count()); var map_it = self.by_int.iterator(); var i: usize = 0; while (map_it.next()) |entry| : (i += 1) owned[i] = .{ .key = entry.key_ptr.*, .value = entry.value_ptr.* }; break :blk owned; };
                    defer if (!use_stack_entries) allocator.free(entries);
                    if (entries.len <= insertion_sort_limit) {
                        var sort_i: usize = 1;
                        while (sort_i < entries.len) : (sort_i += 1) {
                            const item = entries[sort_i];
                            var sort_j = sort_i;
                            while (sort_j > 0 and item.key < entries[sort_j - 1].key) : (sort_j -= 1) entries[sort_j] = entries[sort_j - 1];
                            entries[sort_j] = item;
                        }
                    } else {
                        const entries_already_sorted = sorted: {
                            var check_i: usize = 1;
                            while (check_i < entries.len) : (check_i += 1) {
                                if (entries[check_i].key < entries[check_i - 1].key) break :sorted false;
                            }
                            break :sorted true;
                        };
                        if (!entries_already_sorted) {
                            std.mem.sort(by_intEntry, entries, {}, struct { fn lessThan(_: void, a: by_intEntry, b: by_intEntry) bool { return a.key < b.key; } }.lessThan);
                        }
                    }
                    for (entries) |entry| {
                        if (!pbz.validateUtf8(entry.value)) return error.InvalidUtf8;
                        const entry_len = 1 + pbz.wire.encodedVarintSize(@as(u64, @bitCast(@as(i64, entry.key)))) + 1 + pbz.wire.encodedVarintSize(entry.value.len) + entry.value.len;
                        w.writeTagAssumeCapacity(1, .length_delimited);
                        w.writeVarintAssumeCapacity(entry_len);
                        w.writeInt32AssumeCapacity(1, entry.key);
                        w.writeStringAssumeCapacity(2, entry.value);
                    }
                }
                if (self.by_bool.count() != 0) {
                    const insertion_sort_limit: usize = 32;
                    const stack_entry_count: usize = @max(insertion_sort_limit, (32 * 1024) / @max(@sizeOf(by_boolEntry), 1));
                    var stack_entries: [stack_entry_count]by_boolEntry = undefined;
                    const use_stack_entries = self.by_bool.count() <= stack_entries.len;
                    const entries = if (use_stack_entries) blk: { var map_it = self.by_bool.iterator(); var i: usize = 0; while (map_it.next()) |entry| : (i += 1) stack_entries[i] = .{ .key = entry.key_ptr.*, .value = entry.value_ptr.* }; break :blk stack_entries[0..self.by_bool.count()]; } else blk: { const owned = try allocator.alloc(by_boolEntry, self.by_bool.count()); var map_it = self.by_bool.iterator(); var i: usize = 0; while (map_it.next()) |entry| : (i += 1) owned[i] = .{ .key = entry.key_ptr.*, .value = entry.value_ptr.* }; break :blk owned; };
                    defer if (!use_stack_entries) allocator.free(entries);
                    if (entries.len <= insertion_sort_limit) {
                        var sort_i: usize = 1;
                        while (sort_i < entries.len) : (sort_i += 1) {
                            const item = entries[sort_i];
                            var sort_j = sort_i;
                            while (sort_j > 0 and !item.key and entries[sort_j - 1].key) : (sort_j -= 1) entries[sort_j] = entries[sort_j - 1];
                            entries[sort_j] = item;
                        }
                    } else {
                        const entries_already_sorted = sorted: {
                            var check_i: usize = 1;
                            while (check_i < entries.len) : (check_i += 1) {
                                if (!entries[check_i].key and entries[check_i - 1].key) break :sorted false;
                            }
                            break :sorted true;
                        };
                        if (!entries_already_sorted) {
                            std.mem.sort(by_boolEntry, entries, {}, struct { fn lessThan(_: void, a: by_boolEntry, b: by_boolEntry) bool { return !a.key and b.key; } }.lessThan);
                        }
                    }
                    for (entries) |entry| {
                        const entry_len = 1 + (if (entry.key) @as(usize, 1) else @as(usize, 1)) + 1 + pbz.wire.encodedVarintSize(@as(u64, @bitCast(@as(i64, entry.value))));
                        w.writeTagAssumeCapacity(2, .length_delimited);
                        w.writeVarintAssumeCapacity(entry_len);
                        w.writeBoolAssumeCapacity(1, entry.key);
                        w.writeInt32AssumeCapacity(2, entry.value);
                    }
                }
                if (self.by_i64.count() != 0) {
                    const insertion_sort_limit: usize = 32;
                    const stack_entry_count: usize = @max(insertion_sort_limit, (32 * 1024) / @max(@sizeOf(by_i64Entry), 1));
                    var stack_entries: [stack_entry_count]by_i64Entry = undefined;
                    const use_stack_entries = self.by_i64.count() <= stack_entries.len;
                    const entries = if (use_stack_entries) blk: { var map_it = self.by_i64.iterator(); var i: usize = 0; while (map_it.next()) |entry| : (i += 1) stack_entries[i] = .{ .key = entry.key_ptr.*, .value = entry.value_ptr.* }; break :blk stack_entries[0..self.by_i64.count()]; } else blk: { const owned = try allocator.alloc(by_i64Entry, self.by_i64.count()); var map_it = self.by_i64.iterator(); var i: usize = 0; while (map_it.next()) |entry| : (i += 1) owned[i] = .{ .key = entry.key_ptr.*, .value = entry.value_ptr.* }; break :blk owned; };
                    defer if (!use_stack_entries) allocator.free(entries);
                    if (entries.len <= insertion_sort_limit) {
                        var sort_i: usize = 1;
                        while (sort_i < entries.len) : (sort_i += 1) {
                            const item = entries[sort_i];
                            var sort_j = sort_i;
                            while (sort_j > 0 and item.key < entries[sort_j - 1].key) : (sort_j -= 1) entries[sort_j] = entries[sort_j - 1];
                            entries[sort_j] = item;
                        }
                    } else {
                        const entries_already_sorted = sorted: {
                            var check_i: usize = 1;
                            while (check_i < entries.len) : (check_i += 1) {
                                if (entries[check_i].key < entries[check_i - 1].key) break :sorted false;
                            }
                            break :sorted true;
                        };
                        if (!entries_already_sorted) {
                            std.mem.sort(by_i64Entry, entries, {}, struct { fn lessThan(_: void, a: by_i64Entry, b: by_i64Entry) bool { return a.key < b.key; } }.lessThan);
                        }
                    }
                    for (entries) |entry| {
                        if (!pbz.validateUtf8(entry.value)) return error.InvalidUtf8;
                        const entry_len = 1 + pbz.wire.encodedVarintSize(@as(u64, @bitCast(entry.key))) + 1 + pbz.wire.encodedVarintSize(entry.value.len) + entry.value.len;
                        w.writeTagAssumeCapacity(3, .length_delimited);
                        w.writeVarintAssumeCapacity(entry_len);
                        w.writeInt64AssumeCapacity(1, entry.key);
                        w.writeStringAssumeCapacity(2, entry.value);
                    }
                }
                if (self.by_u64.count() != 0) {
                    const insertion_sort_limit: usize = 32;
                    const stack_entry_count: usize = @max(insertion_sort_limit, (32 * 1024) / @max(@sizeOf(by_u64Entry), 1));
                    var stack_entries: [stack_entry_count]by_u64Entry = undefined;
                    const use_stack_entries = self.by_u64.count() <= stack_entries.len;
                    const entries = if (use_stack_entries) blk: { var map_it = self.by_u64.iterator(); var i: usize = 0; while (map_it.next()) |entry| : (i += 1) stack_entries[i] = .{ .key = entry.key_ptr.*, .value = entry.value_ptr.* }; break :blk stack_entries[0..self.by_u64.count()]; } else blk: { const owned = try allocator.alloc(by_u64Entry, self.by_u64.count()); var map_it = self.by_u64.iterator(); var i: usize = 0; while (map_it.next()) |entry| : (i += 1) owned[i] = .{ .key = entry.key_ptr.*, .value = entry.value_ptr.* }; break :blk owned; };
                    defer if (!use_stack_entries) allocator.free(entries);
                    if (entries.len <= insertion_sort_limit) {
                        var sort_i: usize = 1;
                        while (sort_i < entries.len) : (sort_i += 1) {
                            const item = entries[sort_i];
                            var sort_j = sort_i;
                            while (sort_j > 0 and item.key < entries[sort_j - 1].key) : (sort_j -= 1) entries[sort_j] = entries[sort_j - 1];
                            entries[sort_j] = item;
                        }
                    } else {
                        const entries_already_sorted = sorted: {
                            var check_i: usize = 1;
                            while (check_i < entries.len) : (check_i += 1) {
                                if (entries[check_i].key < entries[check_i - 1].key) break :sorted false;
                            }
                            break :sorted true;
                        };
                        if (!entries_already_sorted) {
                            std.mem.sort(by_u64Entry, entries, {}, struct { fn lessThan(_: void, a: by_u64Entry, b: by_u64Entry) bool { return a.key < b.key; } }.lessThan);
                        }
                    }
                    for (entries) |entry| {
                        if (!pbz.validateUtf8(entry.value)) return error.InvalidUtf8;
                        const entry_len = 1 + pbz.wire.encodedVarintSize(entry.key) + 1 + pbz.wire.encodedVarintSize(entry.value.len) + entry.value.len;
                        w.writeTagAssumeCapacity(4, .length_delimited);
                        w.writeVarintAssumeCapacity(entry_len);
                        w.writeUInt64AssumeCapacity(1, entry.key);
                        w.writeStringAssumeCapacity(2, entry.value);
                    }
                }
                try pbz.wire.writeRawFieldsDeterministicAssumeCapacity(allocator, self._unknown_fields, w);
            }

            pub fn encodeDeterministic(self: @This(), allocator: std.mem.Allocator) ![]u8 {
                var w = pbz.Writer.init(allocator);
                errdefer w.deinit();
                try w.bytes.ensureTotalCapacity(allocator, self.encodedSize());
                try self.writeDeterministicToAssumeCapacity(allocator, &w);
                return try w.toOwnedSlice();
            }

            pub fn encodeDeterministicInto(self: @This(), allocator: std.mem.Allocator, buffer: []u8) ![]u8 {
                const size = self.encodedSize();
                if (buffer.len < size) return error.NoSpaceLeft;
                var w = pbz.Writer.initBuffer(std.heap.page_allocator, buffer[0..size]);
                try self.writeDeterministicToAssumeCapacity(allocator, &w);
                return buffer[0..w.slice().len];
            }

            pub fn encodeDeterministicIntoAssumeCapacity(self: @This(), allocator: std.mem.Allocator, buffer: []u8) ![]u8 {
                var w = pbz.Writer.initBuffer(std.heap.page_allocator, buffer);
                try self.writeDeterministicToAssumeCapacity(allocator, &w);
                return buffer[0..w.slice().len];
            }

            pub fn encodeDeterministicInitialized(self: @This(), allocator: std.mem.Allocator) ![]u8 {
                try self.validateRequiredRecursive(allocator);
                return try self.encodeDeterministic(allocator);
            }

            pub fn encodeInitialized(self: @This(), allocator: std.mem.Allocator) ![]u8 {
                try self.validateRequiredRecursive(allocator);
                return try self.encode(allocator);
            }

            /// Decode from wire bytes. String/bytes fields borrow the input slice;
            /// use decodeOwned when the decoded message must outlive the input.
            pub fn decode(allocator: std.mem.Allocator, bytes: []const u8) !@This() {
                var r = pbz.Reader.init(bytes);
                return try @This().decodeFromReader(allocator, &r);
            }

            /// Decode from an existing reader. String/bytes fields borrow the reader input.
            pub fn decodeFromReader(allocator: std.mem.Allocator, r: *pbz.Reader) anyerror!@This() {
                var self = @This().init();
                errdefer self.deinit(allocator);
                var _unknown_fields_list: std.ArrayList([]const u8) = .empty;
                errdefer pbz.wire.deinitRawFieldList(allocator, &_unknown_fields_list);
                while (try r.nextTag()) |tag| {
                    if (!@This().decodeAcceptsTag(tag)) {
                        try pbz.wire.appendSkippedRawField(allocator, &_unknown_fields_list, r, r.lastTagStart(), tag);
                    continue;
                    }
                    switch (tag.number) {
                        1 => {
                            var entry = by_intEntry{};
                            const payload = try r.readBytes();
                            var entry_reader = try r.nested(payload);
                            while (try entry_reader.nextTag()) |entry_tag| {
                                switch (entry_tag.number) {
                                    1 => {
                                        if (entry_tag.wire_type != .varint) {
                                            try entry_reader.skipValue(entry_tag);
                                        } else {
                                            entry.key = try entry_reader.readInt32();
                                        }
                                    },
                                    2 => {
                                        if (entry_tag.wire_type != .length_delimited) {
                                            try entry_reader.skipValue(entry_tag);
                                        } else {
                                            const value = try entry_reader.readBytes();
                                            if (!pbz.validateUtf8(value)) return error.InvalidUtf8;
                                            entry.value = value;
                                        }
                                    },
                                    else => try entry_reader.skipValue(entry_tag),
                                }
                            }
                            try @This().putMapEntry_by_int(allocator, &self.by_int, entry);
                        },
                        2 => {
                            var entry = by_boolEntry{};
                            const payload = try r.readBytes();
                            var entry_reader = try r.nested(payload);
                            while (try entry_reader.nextTag()) |entry_tag| {
                                switch (entry_tag.number) {
                                    1 => {
                                        if (entry_tag.wire_type != .varint) {
                                            try entry_reader.skipValue(entry_tag);
                                        } else {
                                            entry.key = try entry_reader.readBool();
                                        }
                                    },
                                    2 => {
                                        if (entry_tag.wire_type != .varint) {
                                            try entry_reader.skipValue(entry_tag);
                                        } else {
                                            entry.value = try entry_reader.readInt32();
                                        }
                                    },
                                    else => try entry_reader.skipValue(entry_tag),
                                }
                            }
                            try @This().putMapEntry_by_bool(allocator, &self.by_bool, entry);
                        },
                        3 => {
                            var entry = by_i64Entry{};
                            const payload = try r.readBytes();
                            var entry_reader = try r.nested(payload);
                            while (try entry_reader.nextTag()) |entry_tag| {
                                switch (entry_tag.number) {
                                    1 => {
                                        if (entry_tag.wire_type != .varint) {
                                            try entry_reader.skipValue(entry_tag);
                                        } else {
                                            entry.key = try entry_reader.readInt64();
                                        }
                                    },
                                    2 => {
                                        if (entry_tag.wire_type != .length_delimited) {
                                            try entry_reader.skipValue(entry_tag);
                                        } else {
                                            const value = try entry_reader.readBytes();
                                            if (!pbz.validateUtf8(value)) return error.InvalidUtf8;
                                            entry.value = value;
                                        }
                                    },
                                    else => try entry_reader.skipValue(entry_tag),
                                }
                            }
                            try @This().putMapEntry_by_i64(allocator, &self.by_i64, entry);
                        },
                        4 => {
                            var entry = by_u64Entry{};
                            const payload = try r.readBytes();
                            var entry_reader = try r.nested(payload);
                            while (try entry_reader.nextTag()) |entry_tag| {
                                switch (entry_tag.number) {
                                    1 => {
                                        if (entry_tag.wire_type != .varint) {
                                            try entry_reader.skipValue(entry_tag);
                                        } else {
                                            entry.key = try entry_reader.readUInt64();
                                        }
                                    },
                                    2 => {
                                        if (entry_tag.wire_type != .length_delimited) {
                                            try entry_reader.skipValue(entry_tag);
                                        } else {
                                            const value = try entry_reader.readBytes();
                                            if (!pbz.validateUtf8(value)) return error.InvalidUtf8;
                                            entry.value = value;
                                        }
                                    },
                                    else => try entry_reader.skipValue(entry_tag),
                                }
                            }
                            try @This().putMapEntry_by_u64(allocator, &self.by_u64, entry);
                        },
                        else => try pbz.wire.appendSkippedRawField(allocator, &_unknown_fields_list, r, r.lastTagStart(), tag),
                    }
                }
                self._unknown_fields = try pbz.wire.rawFieldListToOwnedSlice(allocator, &_unknown_fields_list);
                return self;
            }

            fn decodeAcceptsTag(tag: pbz.wire.Tag) bool {
                return switch (tag.number) {
                    1 => tag.wire_type == .length_delimited,
                    2 => tag.wire_type == .length_delimited,
                    3 => tag.wire_type == .length_delimited,
                    4 => tag.wire_type == .length_delimited,
                    else => true,
                };
            }


            /// Decode into an existing message, reusing repeated/map storage.
            /// String/bytes fields still borrow the input slice.
            pub fn decodeReuse(self: *@This(), allocator: std.mem.Allocator, bytes: []const u8) !void {
                pbz.wire.clearRawFields(allocator, &self._unknown_fields);
                self.by_int.clearRetainingCapacity();
                self.by_bool.clearRetainingCapacity();
                self.by_i64.clearRetainingCapacity();
                self.by_u64.clearRetainingCapacity();
                if (self._json_arena) |arena| { _ = arena.reset(.retain_capacity); }
                errdefer self.deinit(allocator);
                var _unknown_fields_list: std.ArrayList([]const u8) = .empty;
                errdefer pbz.wire.deinitRawFieldList(allocator, &_unknown_fields_list);
                var r = pbz.Reader.init(bytes);
                while (try r.nextTag()) |tag| {
                    if (!@This().decodeAcceptsTag(tag)) {
                        try pbz.wire.appendSkippedRawField(allocator, &_unknown_fields_list, &r, r.lastTagStart(), tag);
                    continue;
                    }
                    switch (tag.number) {
                        1 => {
                            var entry = by_intEntry{};
                            const payload = try r.readBytes();
                            var entry_reader = try r.nested(payload);
                            while (try entry_reader.nextTag()) |entry_tag| {
                                switch (entry_tag.number) {
                                    1 => {
                                        if (entry_tag.wire_type != .varint) {
                                            try entry_reader.skipValue(entry_tag);
                                        } else {
                                            entry.key = try entry_reader.readInt32();
                                        }
                                    },
                                    2 => {
                                        if (entry_tag.wire_type != .length_delimited) {
                                            try entry_reader.skipValue(entry_tag);
                                        } else {
                                            const value = try entry_reader.readBytes();
                                            if (!pbz.validateUtf8(value)) return error.InvalidUtf8;
                                            entry.value = value;
                                        }
                                    },
                                    else => try entry_reader.skipValue(entry_tag),
                                }
                            }
                            try @This().putMapEntry_by_int(allocator, &self.by_int, entry);
                        },
                        2 => {
                            var entry = by_boolEntry{};
                            const payload = try r.readBytes();
                            var entry_reader = try r.nested(payload);
                            while (try entry_reader.nextTag()) |entry_tag| {
                                switch (entry_tag.number) {
                                    1 => {
                                        if (entry_tag.wire_type != .varint) {
                                            try entry_reader.skipValue(entry_tag);
                                        } else {
                                            entry.key = try entry_reader.readBool();
                                        }
                                    },
                                    2 => {
                                        if (entry_tag.wire_type != .varint) {
                                            try entry_reader.skipValue(entry_tag);
                                        } else {
                                            entry.value = try entry_reader.readInt32();
                                        }
                                    },
                                    else => try entry_reader.skipValue(entry_tag),
                                }
                            }
                            try @This().putMapEntry_by_bool(allocator, &self.by_bool, entry);
                        },
                        3 => {
                            var entry = by_i64Entry{};
                            const payload = try r.readBytes();
                            var entry_reader = try r.nested(payload);
                            while (try entry_reader.nextTag()) |entry_tag| {
                                switch (entry_tag.number) {
                                    1 => {
                                        if (entry_tag.wire_type != .varint) {
                                            try entry_reader.skipValue(entry_tag);
                                        } else {
                                            entry.key = try entry_reader.readInt64();
                                        }
                                    },
                                    2 => {
                                        if (entry_tag.wire_type != .length_delimited) {
                                            try entry_reader.skipValue(entry_tag);
                                        } else {
                                            const value = try entry_reader.readBytes();
                                            if (!pbz.validateUtf8(value)) return error.InvalidUtf8;
                                            entry.value = value;
                                        }
                                    },
                                    else => try entry_reader.skipValue(entry_tag),
                                }
                            }
                            try @This().putMapEntry_by_i64(allocator, &self.by_i64, entry);
                        },
                        4 => {
                            var entry = by_u64Entry{};
                            const payload = try r.readBytes();
                            var entry_reader = try r.nested(payload);
                            while (try entry_reader.nextTag()) |entry_tag| {
                                switch (entry_tag.number) {
                                    1 => {
                                        if (entry_tag.wire_type != .varint) {
                                            try entry_reader.skipValue(entry_tag);
                                        } else {
                                            entry.key = try entry_reader.readUInt64();
                                        }
                                    },
                                    2 => {
                                        if (entry_tag.wire_type != .length_delimited) {
                                            try entry_reader.skipValue(entry_tag);
                                        } else {
                                            const value = try entry_reader.readBytes();
                                            if (!pbz.validateUtf8(value)) return error.InvalidUtf8;
                                            entry.value = value;
                                        }
                                    },
                                    else => try entry_reader.skipValue(entry_tag),
                                }
                            }
                            try @This().putMapEntry_by_u64(allocator, &self.by_u64, entry);
                        },
                        else => try pbz.wire.appendSkippedRawField(allocator, &_unknown_fields_list, &r, r.lastTagStart(), tag),
                    }
                }
                self._unknown_fields = try pbz.wire.rawFieldListToOwnedSlice(allocator, &_unknown_fields_list);
            }

            /// Decode into an existing message, reusing arrays/maps and retained owned string storage.
            pub fn decodeOwnedReuse(self: *@This(), allocator: std.mem.Allocator, bytes: []const u8) !void {
                errdefer self.deinit(allocator);
                try self.decodeReuse(allocator, bytes);
                try self.adoptOwned(allocator);
            }

            pub fn decodeOwned(allocator: std.mem.Allocator, bytes: []const u8) !@This() {
                var self = try @This().decode(allocator, bytes);
                errdefer self.deinit(allocator);
                try self.adoptOwned(allocator);
                return self;
            }

            /// Decode and validate required fields. String/bytes fields borrow the input slice.
            pub fn decodeInitialized(allocator: std.mem.Allocator, bytes: []const u8) !@This() {
                var self = try @This().decode(allocator, bytes);
                errdefer self.deinit(allocator);
                try self.validateRequiredRecursive(allocator);
                return self;
            }

            /// Decode, deep-copy, and validate required fields.
            pub fn decodeOwnedInitialized(allocator: std.mem.Allocator, bytes: []const u8) !@This() {
                var self = try @This().decodeOwned(allocator, bytes);
                errdefer self.deinit(allocator);
                try self.validateRequiredRecursive(allocator);
                return self;
            }

            pub fn missingRequiredFieldName(self: @This()) ?[]const u8 {
                _ = &self;
                return null;
            }

            pub fn missingRequiredFieldPath(self: @This(), allocator: std.mem.Allocator) anyerror!?[]u8 {
                _ = &self; _ = &allocator;
                return null;
            }

            pub fn validateRequired(self: @This()) !void {
                if (self.missingRequiredFieldName() != null) return error.MissingRequiredField;
            }

            pub fn validateRequiredRecursive(self: @This(), allocator: std.mem.Allocator) anyerror!void {
                try self.validateRequired();
                _ = &allocator;
            }

            pub const JsonStringifyOptions = pbz.format.JsonStringifyOptions;

            pub fn jsonStringifyAlloc(self: @This(), allocator: std.mem.Allocator) ![]u8 {
                return try self.jsonStringifyAllocWithOptions(allocator, .{});
            }

            pub fn jsonStringifyAllocWithOptions(self: @This(), allocator: std.mem.Allocator, options: @This().JsonStringifyOptions) ![]u8 {
                var out: std.Io.Writer.Allocating = try std.Io.Writer.Allocating.initCapacity(allocator, 512);
                errdefer out.deinit();
                try self.jsonStringifyWithOptions(allocator, &out.writer, options);
                return try out.toOwnedSlice();
            }

            pub fn jsonStringify(self: @This(), writer: *std.Io.Writer) !void {
                try self.jsonStringifyWithOptions(std.heap.page_allocator, writer, .{});
            }

            pub fn jsonStringifyWithAllocator(self: @This(), allocator: std.mem.Allocator, writer: *std.Io.Writer) !void {
                try self.jsonStringifyWithOptions(allocator, writer, .{});
            }

            pub fn jsonStringifyWithOptions(self: @This(), allocator: std.mem.Allocator, writer: *std.Io.Writer, options: @This().JsonStringifyOptions) anyerror!void {
                _ = &allocator;
                _ = &options;
                try writer.writeAll("{");
                var first = true;
                if (self.by_int.count() != 0 or options.always_print_primitive_fields) {
                    try writer.writeAll(if (options.preserve_proto_field_names) (if (first) "\"by_int\":" else ",\"by_int\":") else (if (first) "\"byInt\":" else ",\"byInt\":")); first = false;
                    try writer.writeAll("{");
                    var map_it = self.by_int.iterator();
                    var i: usize = 0;
                    while (map_it.next()) |map_entry| : (i += 1) {
                        const entry = by_intEntry{ .key = map_entry.key_ptr.*, .value = map_entry.value_ptr.* };
                        if (i != 0) try writer.writeAll(",");
                        try writer.print("\"{d}\"", .{entry.key});
                        try writer.writeAll(":");
                        try @This().jsonWriteString(writer, entry.value);
                    }
                    try writer.writeAll("}");
                }
                if (self.by_bool.count() != 0 or options.always_print_primitive_fields) {
                    try writer.writeAll(if (options.preserve_proto_field_names) (if (first) "\"by_bool\":" else ",\"by_bool\":") else (if (first) "\"byBool\":" else ",\"byBool\":")); first = false;
                    try writer.writeAll("{");
                    var map_it = self.by_bool.iterator();
                    var i: usize = 0;
                    while (map_it.next()) |map_entry| : (i += 1) {
                        const entry = by_boolEntry{ .key = map_entry.key_ptr.*, .value = map_entry.value_ptr.* };
                        if (i != 0) try writer.writeAll(",");
                        try writer.writeAll(if (entry.key) "\"true\"" else "\"false\"");
                        try writer.writeAll(":");
                        try writer.print("{d}", .{entry.value});
                    }
                    try writer.writeAll("}");
                }
                if (self.by_i64.count() != 0 or options.always_print_primitive_fields) {
                    try writer.writeAll(if (options.preserve_proto_field_names) (if (first) "\"by_i64\":" else ",\"by_i64\":") else (if (first) "\"byI64\":" else ",\"byI64\":")); first = false;
                    try writer.writeAll("{");
                    var map_it = self.by_i64.iterator();
                    var i: usize = 0;
                    while (map_it.next()) |map_entry| : (i += 1) {
                        const entry = by_i64Entry{ .key = map_entry.key_ptr.*, .value = map_entry.value_ptr.* };
                        if (i != 0) try writer.writeAll(",");
                        try writer.print("\"{d}\"", .{entry.key});
                        try writer.writeAll(":");
                        try @This().jsonWriteString(writer, entry.value);
                    }
                    try writer.writeAll("}");
                }
                if (self.by_u64.count() != 0 or options.always_print_primitive_fields) {
                    try writer.writeAll(if (options.preserve_proto_field_names) (if (first) "\"by_u64\":" else ",\"by_u64\":") else (if (first) "\"byU64\":" else ",\"byU64\":")); first = false;
                    try writer.writeAll("{");
                    var map_it = self.by_u64.iterator();
                    var i: usize = 0;
                    while (map_it.next()) |map_entry| : (i += 1) {
                        const entry = by_u64Entry{ .key = map_entry.key_ptr.*, .value = map_entry.value_ptr.* };
                        if (i != 0) try writer.writeAll(",");
                        try writer.print("\"{d}\"", .{entry.key});
                        try writer.writeAll(":");
                        try @This().jsonWriteString(writer, entry.value);
                    }
                    try writer.writeAll("}");
                }
                try writer.writeAll("}");
            }

            pub const JsonParseOptions = pbz.format.JsonParseOptions;

            pub fn jsonParse(allocator: std.mem.Allocator, text: []const u8) !@This() {
                return try @This().jsonParseWithOptions(allocator, text, .{});
            }

            pub fn jsonParseWithOptions(allocator: std.mem.Allocator, text: []const u8, options: @This().JsonParseOptions) !@This() {
                var arena = try allocator.create(std.heap.ArenaAllocator);
                errdefer allocator.destroy(arena);
                arena.* = std.heap.ArenaAllocator.init(allocator);
                errdefer arena.deinit();
                const owned_text = try arena.allocator().dupe(u8, text);
                const parsed = try pbz.json.parseValueTree(arena.allocator(), owned_text, .{});
                var self = try @This().jsonParseValueWithOptions(allocator, arena.allocator(), parsed, options);
                self._json_arena = arena;
                return self;
            }

            /// Parse a pre-parsed JSON subtree without serializing it back to text first.
            /// The caller must keep `arena_allocator` alive for decoded bytes and keep
            /// the text backing `json_value` alive for borrowed string slices.
            pub fn jsonParseValue(allocator: std.mem.Allocator, arena_allocator: std.mem.Allocator, json_value: pbz.json.Value) !@This() {
                return try @This().jsonParseValueWithOptions(allocator, arena_allocator, json_value, .{});
            }

            /// Option-bearing variant of jsonParseValue for generated nested-message parsers.
            pub fn jsonParseValueWithOptions(allocator: std.mem.Allocator, arena_allocator: std.mem.Allocator, json_value: pbz.json.Value, options: @This().JsonParseOptions) anyerror!@This() {
                var self = @This().init();
                errdefer self.deinit(allocator);
                try self.jsonFillFromValue(allocator, arena_allocator, json_value, options.ignore_unknown_fields);
                return self;
            }

            pub fn jsonParseInitialized(allocator: std.mem.Allocator, text: []const u8) !@This() {
                var self = try @This().jsonParse(allocator, text);
                errdefer self.deinit(allocator);
                try self.validateRequiredRecursive(allocator);
                return self;
            }

            pub fn jsonParseInitializedWithOptions(allocator: std.mem.Allocator, text: []const u8, options: @This().JsonParseOptions) !@This() {
                var self = try @This().jsonParseWithOptions(allocator, text, options);
                errdefer self.deinit(allocator);
                try self.validateRequiredRecursive(allocator);
                return self;
            }

            fn jsonFillFromValue(self: *@This(), allocator: std.mem.Allocator, arena_allocator: std.mem.Allocator, json_value: pbz.json.Value, ignore_unknown_fields: bool) !void {
                const options: @This().JsonParseOptions = .{ .ignore_unknown_fields = ignore_unknown_fields };
                _ = &self;
                _ = &allocator;
                _ = &arena_allocator;
                const object = switch (json_value) { .object => |object| object, else => return error.TypeMismatch };
                var _pbz_seen = std.StaticBitSet(4).initEmpty();
                _ = &_pbz_seen;
                var it = object.iterator();
                while (it.next()) |entry| {
                    const key = entry.key;
                    const value = entry.value;
                    if (value == .null) {
                        if (key.len == 6 and std.mem.eql(u8, key, "by_int") or key.len == 5 and std.mem.eql(u8, key, "byInt")) {
                            if (_pbz_seen.isSet(0)) return error.DuplicateField;
                            _pbz_seen.set(0);
                            @This().deinitMap_by_int(allocator, &self.by_int);
                            continue;
                        }
                        if (key.len == 7 and std.mem.eql(u8, key, "by_bool") or key.len == 6 and std.mem.eql(u8, key, "byBool")) {
                            if (_pbz_seen.isSet(1)) return error.DuplicateField;
                            _pbz_seen.set(1);
                            @This().deinitMap_by_bool(allocator, &self.by_bool);
                            continue;
                        }
                        if (key.len == 6 and std.mem.eql(u8, key, "by_i64") or key.len == 5 and std.mem.eql(u8, key, "byI64")) {
                            if (_pbz_seen.isSet(2)) return error.DuplicateField;
                            _pbz_seen.set(2);
                            @This().deinitMap_by_i64(allocator, &self.by_i64);
                            continue;
                        }
                        if (key.len == 6 and std.mem.eql(u8, key, "by_u64") or key.len == 5 and std.mem.eql(u8, key, "byU64")) {
                            if (_pbz_seen.isSet(3)) return error.DuplicateField;
                            _pbz_seen.set(3);
                            @This().deinitMap_by_u64(allocator, &self.by_u64);
                            continue;
                        }
                        if (options.ignore_unknown_fields) continue;
                        return error.UnknownField;
                    }
                    if (key.len == 6 and std.mem.eql(u8, key, "by_int") or key.len == 5 and std.mem.eql(u8, key, "byInt")) {
                        if (_pbz_seen.isSet(0)) return error.DuplicateField;
                        _pbz_seen.set(0);
                        const object_value = switch (value) { .object => |map_object| map_object, else => return error.TypeMismatch };
                        @This().deinitMap_by_int(allocator, &self.by_int);
                        try self.by_int.ensureUnusedCapacity(allocator, object_value.count());
                        var map_it = object_value.iterator();
                        while (map_it.next()) |map_entry| {
                            try @This().putMapEntry_by_int(allocator, &self.by_int, .{ .key = try std.fmt.parseInt(i32, map_entry.key, 10), .value = try @This().jsonString(map_entry.value) });
                        }
                        continue;
                    }
                    if (key.len == 7 and std.mem.eql(u8, key, "by_bool") or key.len == 6 and std.mem.eql(u8, key, "byBool")) {
                        if (_pbz_seen.isSet(1)) return error.DuplicateField;
                        _pbz_seen.set(1);
                        const object_value = switch (value) { .object => |map_object| map_object, else => return error.TypeMismatch };
                        @This().deinitMap_by_bool(allocator, &self.by_bool);
                        try self.by_bool.ensureUnusedCapacity(allocator, object_value.count());
                        var map_it = object_value.iterator();
                        while (map_it.next()) |map_entry| {
                            try @This().putMapEntry_by_bool(allocator, &self.by_bool, .{ .key = try @This().jsonMapKeyBool(map_entry.key), .value = try @This().jsonInt(i32, map_entry.value) });
                        }
                        continue;
                    }
                    if (key.len == 6 and std.mem.eql(u8, key, "by_i64") or key.len == 5 and std.mem.eql(u8, key, "byI64")) {
                        if (_pbz_seen.isSet(2)) return error.DuplicateField;
                        _pbz_seen.set(2);
                        const object_value = switch (value) { .object => |map_object| map_object, else => return error.TypeMismatch };
                        @This().deinitMap_by_i64(allocator, &self.by_i64);
                        try self.by_i64.ensureUnusedCapacity(allocator, object_value.count());
                        var map_it = object_value.iterator();
                        while (map_it.next()) |map_entry| {
                            try @This().putMapEntry_by_i64(allocator, &self.by_i64, .{ .key = try std.fmt.parseInt(i64, map_entry.key, 10), .value = try @This().jsonString(map_entry.value) });
                        }
                        continue;
                    }
                    if (key.len == 6 and std.mem.eql(u8, key, "by_u64") or key.len == 5 and std.mem.eql(u8, key, "byU64")) {
                        if (_pbz_seen.isSet(3)) return error.DuplicateField;
                        _pbz_seen.set(3);
                        const object_value = switch (value) { .object => |map_object| map_object, else => return error.TypeMismatch };
                        @This().deinitMap_by_u64(allocator, &self.by_u64);
                        try self.by_u64.ensureUnusedCapacity(allocator, object_value.count());
                        var map_it = object_value.iterator();
                        while (map_it.next()) |map_entry| {
                            try @This().putMapEntry_by_u64(allocator, &self.by_u64, .{ .key = try std.fmt.parseInt(u64, map_entry.key, 10), .value = try @This().jsonString(map_entry.value) });
                        }
                        continue;
                    }
                    if (options.ignore_unknown_fields) continue;
                    return error.UnknownField;
                }
            }

            fn jsonInt(comptime T: type, value: pbz.json.Value) !T {
    return try pbz.json.intValue(T, value);
}

fn jsonFloat(comptime T: type, value: pbz.json.Value) !T {
    return switch (value) {
        .integer => |v| @as(T, @floatFromInt(v)),
        .float => |v| blk: {
            const out: T = @floatCast(v);
            if (!std.math.isFinite(out)) return error.InvalidNumber;
            break :blk out;
        },
        .number_string => |text| blk: {
            const out = std.fmt.parseFloat(T, text) catch return error.InvalidNumber;
            if (!std.math.isFinite(out)) return error.InvalidNumber;
            break :blk out;
        },
        .string => |text| if (std.mem.eql(u8, text, "NaN"))
            std.math.nan(T)
        else if (std.mem.eql(u8, text, "Infinity"))
            std.math.inf(T)
        else if (std.mem.eql(u8, text, "-Infinity"))
            -std.math.inf(T)
        else blk: {
            const out = std.fmt.parseFloat(T, text) catch return error.InvalidNumber;
            if (!std.math.isFinite(out)) return error.InvalidNumber;
            break :blk out;
        },
        else => error.TypeMismatch,
    };
}

fn jsonBool(value: pbz.json.Value) !bool {
    return switch (value) {
        .bool => |v| v,
        else => error.TypeMismatch,
    };
}

fn jsonString(value: pbz.json.Value) ![]const u8 {
    return switch (value) {
        .string => |v| v,
        else => error.TypeMismatch,
    };
}

fn jsonBytes(allocator: std.mem.Allocator, value: pbz.json.Value) ![]const u8 {
    return try @This().jsonDecodeBase64(allocator, try @This().jsonString(value));
}

fn jsonEnum(value: pbz.json.Value, comptime names: []const []const u8, comptime numbers: []const i32, comptime closed: bool) !i32 {
    return switch (value) {
        .integer => |v| try @This().jsonEnumNumber(std.math.cast(i32, v) orelse return error.Overflow, numbers, closed),
        .number_string => |text| try @This().jsonEnumNumber(try std.fmt.parseInt(i32, text, 10), numbers, closed),
        .string => |text| {
            inline for (names, 0..) |name, i| {
                if (std.mem.eql(u8, text, name)) return numbers[i];
            }
            return try @This().jsonEnumNumber(std.fmt.parseInt(i32, text, 10) catch return error.InvalidEnumValue, numbers, closed);
        },
        else => error.TypeMismatch,
    };
}

fn jsonEnumNumber(value: i32, comptime numbers: []const i32, comptime closed: bool) !i32 {
    if (closed) {
        inline for (numbers) |number| {
            if (value == number) return value;
        }
        return error.InvalidEnumValue;
    }
    return value;
}

fn jsonWriteEnum(writer: *std.Io.Writer, value: i32, comptime names: []const []const u8, comptime numbers: []const i32, enum_as_name: bool) !void {
    if (!enum_as_name) return try writer.print("{d}", .{value});
    inline for (numbers, 0..) |number, i| {
        if (value == number) return try std.json.Stringify.value(names[i], .{}, writer);
    }
    try writer.print("{d}", .{value});
}

fn textWriteEnum(writer: *std.Io.Writer, value: i32, comptime names: []const []const u8, comptime numbers: []const i32, enum_as_name: bool) !void {
    if (!enum_as_name) return try writer.print("{d}", .{value});
    inline for (numbers, 0..) |number, i| {
        if (value == number) return try writer.writeAll(names[i]);
    }
    try writer.print("{d}", .{value});
}

fn enumKnown(value: i32, comptime numbers: []const i32) bool {
    inline for (numbers) |number| {
        if (value == number) return true;
    }
    return false;
}

fn textFieldValue(line: []const u8, comptime name: []const u8) ?[]const u8 {
    if (!std.mem.startsWith(u8, line, name)) return null;
    const rest = line[name.len..];
    if (rest.len != 0 and rest[0] == ':') {
        const value = rest[1..];
        if (value.len == 0) return value;
        if (value[0] == ' ') {
            const body = value[1..];
            if (body.len == 0 or (body[0] != ' ' and body[0] != '\t' and body[0] != '\r' and body[body.len - 1] != ' ' and body[body.len - 1] != '\t' and body[body.len - 1] != '\r')) return body;
        } else if (value[0] != '\t' and value[0] != '\r' and value[value.len - 1] != ' ' and value[value.len - 1] != '\t' and value[value.len - 1] != '\r') return value;
    }
    const trimmed = std.mem.trimStart(u8, rest, " \t");
    if (trimmed.len == 0 or trimmed[0] != ':') return null;
    return std.mem.trim(u8, trimmed[1..], " \t\r");
}

fn textBlockField(line: []const u8, comptime name: []const u8) bool {
    if (!std.mem.startsWith(u8, line, name)) return false;
    const rest = line[name.len..];
    if (rest.len == 1 and (rest[0] == '{' or rest[0] == '<')) return true;
    if (rest.len == 2 and rest[0] == ' ' and (rest[1] == '{' or rest[1] == '<')) return true;
    var trimmed = std.mem.trimStart(u8, rest, " \t");
    if (trimmed.len != 0 and trimmed[0] == ':') {
        trimmed = std.mem.trimStart(u8, trimmed[1..], " \t");
    }
    return std.mem.eql(u8, trimmed, "{") or std.mem.eql(u8, trimmed, "<");
}

fn textNormalizeSeparators(allocator: std.mem.Allocator, text: []const u8) ![]u8 {
    var out: std.ArrayList(u8) = .empty;
    errdefer out.deinit(allocator);
    var quote: ?u8 = null;
    var escaped = false;
    var expect_field = true;
    for (text) |c| {
        if (escaped) {
            escaped = false;
            try out.append(allocator, c);
            continue;
        }
        if (quote) |q| {
            if (c == '\\') {
                escaped = true;
            } else if (c == q) {
                quote = null;
            }
            try out.append(allocator, c);
            continue;
        }
        if (c == '"' or c == '\'') {
            quote = c;
            expect_field = false;
            try out.append(allocator, c);
        } else if (c == ';' or c == ',') {
            if (expect_field) return error.InvalidCharacter;
            expect_field = true;
            try out.append(allocator, '\n');
        } else if (c == '{' or c == '<') {
            try out.append(allocator, c);
            try out.append(allocator, '\n');
            expect_field = true;
        } else if (c == '}' or c == '>') {
            try out.append(allocator, '\n');
            try out.append(allocator, c);
            try out.append(allocator, '\n');
            expect_field = false;
        } else {
            if (!std.ascii.isWhitespace(c)) expect_field = false;
            try out.append(allocator, c);
        }
    }
    return try out.toOwnedSlice(allocator);
}

fn textNeedsSeparatorNormalization(text: []const u8) bool {
    var quote: ?u8 = null;
    var escaped = false;
    for (text, 0..) |c, index| {
        if (escaped) {
            escaped = false;
            continue;
        }
        if (quote) |q| {
            if (c == '\\') {
                escaped = true;
            } else if (c == q) {
                quote = null;
            }
            continue;
        }
        if (c == '"' or c == '\'') {
            quote = c;
        } else if (c == ';' or c == ',') {
            return true;
        } else if ((c == '{' or c == '<') and !@This().textSeparatorHasLineAfter(text, index)) {
            return true;
        } else if ((c == '}' or c == '>') and !@This().textSeparatorHasLineBefore(text, index)) {
            return true;
        }
    }
    return false;
}

fn textSeparatorHasLineAfter(text: []const u8, index: usize) bool {
    var i = index + 1;
    while (i < text.len and (text[i] == ' ' or text[i] == '\t' or text[i] == '\r')) : (i += 1) {}
    return i >= text.len or text[i] == '\n';
}

fn textSeparatorHasLineBefore(text: []const u8, index: usize) bool {
    var i = index;
    while (i > 0 and (text[i - 1] == ' ' or text[i - 1] == '\t' or text[i - 1] == '\r')) : (i -= 1) {}
    return i == 0 or text[i - 1] == '\n';
}

fn textCleanLine(raw_line: []const u8, text_has_comments: bool) []const u8 {
    var end = raw_line.len;
    if (!text_has_comments) return @This().textTrimLine(raw_line);
    var quote: ?u8 = null;
    var escaped = false;
    for (raw_line, 0..) |c, i| {
        if (escaped) {
            escaped = false;
            continue;
        }
        if (quote) |q| {
            if (c == '\\') {
                escaped = true;
            } else if (c == q) {
                quote = null;
            }
            continue;
        }
        if (c == '"' or c == '\'') {
            quote = c;
        } else if (c == '#') {
            end = i;
            break;
        }
    }
    return @This().textTrimLine(raw_line[0..end]);
}

fn textTrimLine(raw_line: []const u8) []const u8 {
    if (raw_line.len == 0) return raw_line;
    const first = raw_line[0];
    const last = raw_line[raw_line.len - 1];
    if (first != ' ' and first != '\t' and first != '\r' and last != ' ' and last != '\t' and last != '\r' and last != ';' and last != ',') return raw_line;
    var line = std.mem.trim(u8, raw_line, " \t\r");
    while (line.len != 0 and (line[line.len - 1] == ';' or line[line.len - 1] == ',')) {
        line = std.mem.trim(u8, line[0 .. line.len - 1], " \t\r");
    }
    return line;
}

fn textBool(value: []const u8) !bool {
    if (std.mem.eql(u8, value, "true") or std.mem.eql(u8, value, "t") or std.mem.eql(u8, value, "1")) return true;
    if (std.mem.eql(u8, value, "false") or std.mem.eql(u8, value, "f") or std.mem.eql(u8, value, "0")) return false;
    return error.TypeMismatch;
}

fn textInt(comptime T: type, value: []const u8) !T {
    return try std.fmt.parseInt(T, value, 0);
}

fn textFloat(comptime T: type, value: []const u8) !T {
    var body = value;
    var negative = false;
    if (body.len != 0 and (body[0] == '-' or body[0] == '+')) {
        negative = body[0] == '-';
        body = body[1..];
    }
    if (body.len >= 2 and body[0] == '0' and (body[1] == 'x' or body[1] == 'X')) return error.TypeMismatch;
    if (body.len > 1 and body[0] == '0' and std.ascii.isDigit(body[1]) and std.mem.indexOfAny(u8, body, ".eE") == null) return error.TypeMismatch;
    if (std.ascii.eqlIgnoreCase(body, "nan")) return std.math.nan(T);
    if (std.ascii.eqlIgnoreCase(body, "inf") or std.ascii.eqlIgnoreCase(body, "infinity")) {
        const parsed = std.math.inf(T);
        return if (negative) -parsed else parsed;
    }
    return try std.fmt.parseFloat(T, value);
}

fn textUnquote(allocator: std.mem.Allocator, raw_value: []const u8) ![]const u8 {
    var value = raw_value;
    if (value.len >= 2 and value[0] == '[' and value[value.len - 1] == ']') {
        value = std.mem.trim(u8, value[1 .. value.len - 1], " \\t\\r\\n");
    }
    if (value.len >= 2) {
        const quote = value[0];
        if ((quote == '"' or quote == '\'') and value[value.len - 1] == quote) {
            const body = value[1 .. value.len - 1];
            const escaped_or_closed = if (quote == '"') std.mem.indexOfAny(u8, body, "\\\"") else std.mem.indexOfAny(u8, body, "\\'");
            if (escaped_or_closed == null) return try allocator.dupe(u8, body);
        }
    }
    var out: std.ArrayList(u8) = .empty;
    errdefer out.deinit(allocator);
    var i: usize = 0;
    var read_quoted = false;
    while (true) {
        while (i < value.len and std.ascii.isWhitespace(value[i])) : (i += 1) {}
        if (i >= value.len) break;
        const quote = value[i];
        if (quote != '"' and quote != '\'') {
            if (read_quoted) return error.InvalidEscape;
            try out.appendSlice(allocator, value[i..]);
            break;
        }
        read_quoted = true;
        i += 1;
        var closed = false;
        while (i < value.len) {
            const c = value[i];
            i += 1;
            if (c == quote) {
                closed = true;
                break;
            }
            if (c != '\\') {
                try out.append(allocator, c);
                continue;
            }
            if (i >= value.len) return error.InvalidEscape;
            const esc = value[i];
            i += 1;
            switch (esc) {
                'n' => try out.append(allocator, '\n'),
                'r' => try out.append(allocator, '\r'),
                't' => try out.append(allocator, '\t'),
                'a' => try out.append(allocator, 0x07),
                'b' => try out.append(allocator, 0x08),
                'f' => try out.append(allocator, 0x0c),
                'v' => try out.append(allocator, 0x0b),
                '\\' => try out.append(allocator, '\\'),
                '"' => try out.append(allocator, '"'),
                '\'' => try out.append(allocator, '\''),
                '?' => try out.append(allocator, '?'),
                'x', 'X' => {
                    const start = i;
                    var end = i;
                    var decoded: u8 = 0;
                    while (end < value.len and end < start + 2) : (end += 1) {
                        const digit = @This().textHexDigit(value[end]) orelse break;
                        decoded = decoded * 16 + digit;
                    }
                    if (end == start) return error.InvalidEscape;
                    try out.append(allocator, decoded);
                    i = end;
                },
                'u', 'U' => {
                    const count: usize = if (esc == 'u') 4 else 8;
                    var codepoint: u32 = 0;
                    var digits: usize = 0;
                    while (digits < count) : (digits += 1) {
                        if (i >= value.len) return error.InvalidEscape;
                        const digit = @This().textHexDigit(value[i]) orelse return error.InvalidEscape;
                        codepoint = codepoint * 16 + digit;
                        i += 1;
                    }
                    if (codepoint > 0x10ffff or (codepoint >= 0xd800 and codepoint <= 0xdfff)) return error.InvalidEscape;
                    var buf: [4]u8 = undefined;
                    const len = std.unicode.utf8Encode(@intCast(codepoint), &buf) catch return error.InvalidEscape;
                    try out.appendSlice(allocator, buf[0..len]);
                },
                '0'...'7' => {
                    const start = i - 1;
                    var end = i;
                    var decoded: u16 = esc - '0';
                    while (end < value.len and end < start + 3 and value[end] >= '0' and value[end] <= '7') : (end += 1) {
                        decoded = decoded * 8 + (value[end] - '0');
                    }
                    if (decoded > std.math.maxInt(u8)) return error.Overflow;
                    try out.append(allocator, @intCast(decoded));
                    i = end;
                },
                else => |unknown| try out.append(allocator, unknown),
            }
        }
        if (!closed) return error.InvalidEscape;
    }
    return try out.toOwnedSlice(allocator);
}

fn textHexDigit(c: u8) ?u8 {
    return switch (c) {
        '0'...'9' => c - '0',
        'a'...'f' => c - 'a' + 10,
        'A'...'F' => c - 'A' + 10,
        else => null,
    };
}

fn textEnum(value: []const u8, comptime names: []const []const u8, comptime numbers: []const i32, comptime closed: bool) !i32 {
    inline for (names, 0..) |name, i| {
        if (std.mem.eql(u8, value, name)) return numbers[i];
    }
    const number = try std.fmt.parseInt(i32, value, 10);
    if (closed) {
        inline for (numbers) |known| {
            if (number == known) return number;
        }
        return error.InvalidEnumValue;
    }
    return number;
}

fn textUnknownField(allocator: std.mem.Allocator, line: []const u8) !?[]const u8 {
    var colon_index: ?usize = null;
    for (line, 0..) |c, i| {
        if (c == ':') { colon_index = i; break; }
        if (i == 0 and !std.ascii.isDigit(c)) return null;
        if (i != 0 and !std.ascii.isDigit(c)) return null;
    }
    const idx = colon_index orelse return null;
    const number = try std.fmt.parseInt(pbz.FieldNumber, std.mem.trim(u8, line[0..idx], " \t\r"), 10);
    const value = std.mem.trim(u8, line[idx + 1 ..], " \t\r");
    var raw = pbz.Writer.init(allocator);
    defer raw.deinit();
    if (value.len >= 2 and ((value[0] == '"' and value[value.len - 1] == '"') or (value[0] == '\'' and value[value.len - 1] == '\''))) {
        const bytes = try @This().textUnquote(allocator, value);
        defer allocator.free(bytes);
        try raw.writeBytes(number, bytes);
    } else {
        try raw.writeUInt64(number, try std.fmt.parseInt(u64, value, 0));
    }
    return try raw.toOwnedSlice();
}

fn textUnknownGroup(allocator: std.mem.Allocator, line: []const u8, lines: anytype, text_has_comments: bool) !?[]const u8 {
    var end: usize = 0;
    while (end < line.len and std.ascii.isDigit(line[end])) : (end += 1) {}
    if (end == 0) return null;
    const rest = std.mem.trim(u8, line[end..], " \t\r");
    if (!std.mem.eql(u8, rest, "{") and !std.mem.eql(u8, rest, "<")) return null;
    const number = try std.fmt.parseInt(pbz.FieldNumber, line[0..end], 10);
    var raw = pbz.Writer.init(allocator);
    defer raw.deinit();
    try raw.writeTag(number, .start_group);
    while (lines.next()) |raw_line| {
        const child = @This().textCleanLine(raw_line, text_has_comments);
        if (child.len == 0) continue;
        if (std.mem.eql(u8, child, "}") or std.mem.eql(u8, child, ">")) {
            try raw.writeTag(number, .end_group);
            return try raw.toOwnedSlice();
        }
        if (try @This().textUnknownField(allocator, child)) |field_raw| {
            defer allocator.free(field_raw);
            try raw.appendSlice(field_raw);
            continue;
        }
        if (try @This().textUnknownGroup(allocator, child, lines, text_has_comments)) |group_raw| {
            defer allocator.free(group_raw);
            try raw.appendSlice(group_raw);
            continue;
        }
        return error.UnknownField;
    }
    return error.UnexpectedEof;
}

fn textWriteUnknownRaw(raw: []const u8, writer: *std.Io.Writer) !void {
    var r = pbz.Reader.init(raw);
    while (try r.nextTag()) |tag| try @This().textWriteUnknownField(tag, &r, writer);
}

fn textLikelyUnknownMessage(bytes: []const u8) bool {
    if (bytes.len == 0) return false;
    var reader = pbz.Reader.init(bytes);
    while (true) {
        const tag = reader.nextTag() catch return false;
        const actual = tag orelse return reader.eof();
        reader.skipValue(actual) catch return false;
    }
}

fn textWriteQuotedBytes(bytes: []const u8, writer: *std.Io.Writer) !void {
    try writer.writeByte('"');
    for (bytes) |c| {
        if (c == '\\') try writer.writeAll("\\\\") else if (c == '"') try writer.writeAll("\\\"") else if (c == '\n') try writer.writeAll("\\n") else if (c == '\r') try writer.writeAll("\\r") else if (c == '\t') try writer.writeAll("\\t") else if (c >= 0x20 and c <= 0x7e) try writer.writeByte(c) else try writer.print("\\{o:0>3}", .{c});
    }
    try writer.writeByte('"');
}

fn textWriteUnknownField(tag: pbz.wire.Tag, r: *pbz.Reader, writer: *std.Io.Writer) !void {
    switch (tag.wire_type) {
        .varint => try writer.print("{d}: {d}\n", .{ tag.number, try r.readVarint() }),
        .fixed32 => try writer.print("{d}: {d}\n", .{ tag.number, try r.readFixed32() }),
        .fixed64 => try writer.print("{d}: {d}\n", .{ tag.number, try r.readFixed64() }),
        .length_delimited => {
            const bytes = try r.readBytes();
            if (@This().textLikelyUnknownMessage(bytes)) {
                try writer.print("{d} {{\n", .{tag.number});
                var _pbz_nested_reader = pbz.Reader.init(bytes);
                while (try _pbz_nested_reader.nextTag()) |inner| try @This().textWriteUnknownField(inner, &_pbz_nested_reader, writer);
                try writer.writeAll("}\n");
            } else {
                try writer.print("{d}: ", .{tag.number});
                try @This().textWriteQuotedBytes(bytes, writer);
                try writer.writeByte('\n');
            }
        },
        .start_group => {
            try writer.print("{d} {{\n", .{tag.number});
            while (try r.nextTag()) |inner| {
                if (inner.wire_type == .end_group) {
                    if (inner.number != tag.number) return error.InvalidFieldNumber;
                    try writer.writeAll("}\n");
                    return;
                }
                try @This().textWriteUnknownField(inner, r, writer);
            }
            return error.TruncatedInput;
        },
        .end_group => return error.InvalidWireType,
    }
}

fn textBlock(allocator: std.mem.Allocator, lines: anytype, text_has_comments: bool) ![]u8 {
    var out: std.Io.Writer.Allocating = .init(allocator);
    errdefer out.deinit();
    var depth: usize = 1;
    while (lines.next()) |raw_line| {
        const line = @This().textCleanLine(raw_line, text_has_comments);
        if (line.len == 0) continue;
        if (std.mem.eql(u8, line, "}") or std.mem.eql(u8, line, ">")) {
            depth -= 1;
            if (depth == 0) return try out.toOwnedSlice();
        }
        if (std.mem.endsWith(u8, line, "{") or std.mem.endsWith(u8, line, "<")) depth += 1;
        try out.writer.writeAll(line);
        try out.writer.writeByte('\n');
    }
    return error.UnexpectedEof;
}

fn jsonDecodeBase64(allocator: std.mem.Allocator, value: []const u8) ![]u8 {
    return try pbz.json.decodeBase64(allocator, value);
}

fn jsonMapKeyBool(key: []const u8) !bool {
    if (std.mem.eql(u8, key, "true")) return true;
    if (std.mem.eql(u8, key, "false")) return false;
    return error.TypeMismatch;
}

fn jsonWriteString(writer: *std.Io.Writer, value: []const u8) !void {
    if (!pbz.validateUtf8(value)) return error.InvalidUtf8;
    try std.json.Stringify.value(value, .{}, writer);
}

            pub const TextFormatOptions = struct { enum_as_name: bool = true, print_unknown_fields: bool = false };

            pub fn formatTextAlloc(self: @This(), allocator: std.mem.Allocator) ![]u8 {
                return try self.formatTextAllocWithOptions(allocator, .{});
            }

            pub fn formatTextAllocWithOptions(self: @This(), allocator: std.mem.Allocator, options: @This().TextFormatOptions) ![]u8 {
                var out: std.Io.Writer.Allocating = .init(allocator);
                errdefer out.deinit();
                try self.formatTextWithOptions(allocator, &out.writer, options);
                return try out.toOwnedSlice();
            }

            pub fn formatText(self: @This(), writer: *std.Io.Writer) !void {
                try self.formatTextWithOptions(std.heap.page_allocator, writer, .{});
            }

            pub fn formatTextWithAllocator(self: @This(), allocator: std.mem.Allocator, writer: *std.Io.Writer) !void {
                try self.formatTextWithOptions(allocator, writer, .{});
            }

            pub fn formatTextWithOptions(self: @This(), allocator: std.mem.Allocator, writer: *std.Io.Writer, options: @This().TextFormatOptions) anyerror!void {
                _ = &allocator;
                _ = &options;
                { var map_it = self.by_int.iterator(); while (map_it.next()) |map_entry| {
                    const entry = by_intEntry{ .key = map_entry.key_ptr.*, .value = map_entry.value_ptr.* };
                    try writer.writeAll("by_int {\n");
                    try writer.writeAll("key: "); try writer.print("{d}", .{entry.key}); try writer.writeByte('\n');
                    try writer.writeAll("value: "); if (!pbz.validateUtf8(entry.value)) return error.InvalidUtf8; try @This().textWriteQuotedBytes(entry.value, writer); try writer.writeByte('\n');
                    try writer.writeAll("}\n");
                } }
                { var map_it = self.by_bool.iterator(); while (map_it.next()) |map_entry| {
                    const entry = by_boolEntry{ .key = map_entry.key_ptr.*, .value = map_entry.value_ptr.* };
                    try writer.writeAll("by_bool {\n");
                    try writer.writeAll("key: "); try writer.writeAll(if (entry.key) "true" else "false"); try writer.writeByte('\n');
                    try writer.writeAll("value: "); try writer.print("{d}", .{entry.value}); try writer.writeByte('\n');
                    try writer.writeAll("}\n");
                } }
                { var map_it = self.by_i64.iterator(); while (map_it.next()) |map_entry| {
                    const entry = by_i64Entry{ .key = map_entry.key_ptr.*, .value = map_entry.value_ptr.* };
                    try writer.writeAll("by_i64 {\n");
                    try writer.writeAll("key: "); try writer.print("{d}", .{entry.key}); try writer.writeByte('\n');
                    try writer.writeAll("value: "); if (!pbz.validateUtf8(entry.value)) return error.InvalidUtf8; try @This().textWriteQuotedBytes(entry.value, writer); try writer.writeByte('\n');
                    try writer.writeAll("}\n");
                } }
                { var map_it = self.by_u64.iterator(); while (map_it.next()) |map_entry| {
                    const entry = by_u64Entry{ .key = map_entry.key_ptr.*, .value = map_entry.value_ptr.* };
                    try writer.writeAll("by_u64 {\n");
                    try writer.writeAll("key: "); try writer.print("{d}", .{entry.key}); try writer.writeByte('\n');
                    try writer.writeAll("value: "); if (!pbz.validateUtf8(entry.value)) return error.InvalidUtf8; try @This().textWriteQuotedBytes(entry.value, writer); try writer.writeByte('\n');
                    try writer.writeAll("}\n");
                } }
                for (self._unknown_fields) |raw| {
                    if (options.print_unknown_fields) try @This().textWriteUnknownRaw(raw, writer);
                }
            }

            pub const TextParseOptions = pbz.format.TextParseOptions;

            pub fn parseText(allocator: std.mem.Allocator, text: []const u8) anyerror!@This() {
                return try @This().parseTextWithOptions(allocator, text, .{});
            }

            pub fn parseTextWithOptions(allocator: std.mem.Allocator, text: []const u8, options: @This().TextParseOptions) anyerror!@This() {
                if (options.ignore_unknown_fields) return @This().parseTextConformantWithOptions(allocator, text, options);
                return @This().parseTextFastWithOptions(allocator, text, options) catch |err| switch (err) { error.OutOfMemory => return err, else => @This().parseTextConformantWithOptions(allocator, text, options) };
            }

            pub fn parseTextConformantWithOptions(allocator: std.mem.Allocator, text: []const u8, options: @This().TextParseOptions) anyerror!@This() {
                var local_context = pbz.format.Context.init(allocator, &pbz_format_file);
                defer local_context.deinit();
                const format = try (options.format_context orelse &local_context).resolve(&pbz_format_file);
                const message_descriptor = @This().descriptor(format.file) orelse return error.TypeMismatch;
                var dynamic = try pbz.text.parseAllocWithRegistryAndOptions(allocator, format.file, format.registry, message_descriptor, text, .{ .ignore_unknown_fields = options.ignore_unknown_fields });
                defer dynamic.deinit();
                return try format.fromDynamic(@This(), allocator, &dynamic);
            }

            fn parseTextFastWithOptions(allocator: std.mem.Allocator, text: []const u8, options: @This().TextParseOptions) anyerror!@This() {
                _ = &options;
                var self = @This().init();
                errdefer self.deinit(allocator);
                var by_int_list: std.ArrayList(by_intEntry) = .empty;
                defer by_int_list.deinit(allocator);
                var by_bool_list: std.ArrayList(by_boolEntry) = .empty;
                defer by_bool_list.deinit(allocator);
                var by_i64_list: std.ArrayList(by_i64Entry) = .empty;
                defer by_i64_list.deinit(allocator);
                var by_u64_list: std.ArrayList(by_u64Entry) = .empty;
                defer by_u64_list.deinit(allocator);
                var _unknown_fields_list: std.ArrayList([]const u8) = .empty;
                errdefer pbz.wire.deinitRawFieldList(allocator, &_unknown_fields_list);
                const needs_normalized_text = @This().textNeedsSeparatorNormalization(text);
                const normalized_text = if (needs_normalized_text) try @This().textNormalizeSeparators(allocator, text) else text;
                defer if (needs_normalized_text) allocator.free(normalized_text);
                const text_has_comments = std.mem.indexOfScalar(u8, normalized_text, '#') != null;
                var lines = std.mem.splitScalar(u8, normalized_text, '\n');
                while (lines.next()) |raw_line| {
                    const line = @This().textCleanLine(raw_line, text_has_comments);
                    if (line.len == 0) continue;
                    if (@This().textBlockField(line, "by_int") or @This().textBlockField(line, "byInt")) {
                        var entry = by_intEntry{};
                        const expected_close: u8 = if (std.mem.endsWith(u8, line, "{")) '}' else '>';
                        var entry_closed = false;
                        while (lines.next()) |raw_entry_line| {
                            const entry_line = @This().textCleanLine(raw_entry_line, text_has_comments);
                            if (entry_line.len == 0) continue;
                            if (std.mem.eql(u8, entry_line, "}") or std.mem.eql(u8, entry_line, ">")) { if (entry_line[0] != expected_close) return error.UnexpectedToken; entry_closed = true; break; }
                            if (@This().textFieldValue(entry_line, "key")) |raw_key| { entry.key = try @This().textInt(i32, raw_key); continue; }
                            if (@This().textFieldValue(entry_line, "value")) |raw_value| { entry.value = blk: { const decoded = try @This().textUnquote(try self._pbzOwnedAllocator(allocator), raw_value); if (!pbz.validateUtf8(decoded)) return error.InvalidUtf8; break :blk decoded; }; continue; }
                            return error.UnknownField;
                        }
                        if (!entry_closed) return error.UnexpectedEof;
                        try @This().appendOrReplaceMapEntry_by_int(allocator, &by_int_list, entry);
                        continue;
                    }
                    if (@This().textBlockField(line, "by_bool") or @This().textBlockField(line, "byBool")) {
                        var entry = by_boolEntry{};
                        const expected_close: u8 = if (std.mem.endsWith(u8, line, "{")) '}' else '>';
                        var entry_closed = false;
                        while (lines.next()) |raw_entry_line| {
                            const entry_line = @This().textCleanLine(raw_entry_line, text_has_comments);
                            if (entry_line.len == 0) continue;
                            if (std.mem.eql(u8, entry_line, "}") or std.mem.eql(u8, entry_line, ">")) { if (entry_line[0] != expected_close) return error.UnexpectedToken; entry_closed = true; break; }
                            if (@This().textFieldValue(entry_line, "key")) |raw_key| { entry.key = try @This().textBool(raw_key); continue; }
                            if (@This().textFieldValue(entry_line, "value")) |raw_value| { entry.value = try @This().textInt(i32, raw_value); continue; }
                            return error.UnknownField;
                        }
                        if (!entry_closed) return error.UnexpectedEof;
                        try @This().appendOrReplaceMapEntry_by_bool(allocator, &by_bool_list, entry);
                        continue;
                    }
                    if (@This().textBlockField(line, "by_i64") or @This().textBlockField(line, "byI64")) {
                        var entry = by_i64Entry{};
                        const expected_close: u8 = if (std.mem.endsWith(u8, line, "{")) '}' else '>';
                        var entry_closed = false;
                        while (lines.next()) |raw_entry_line| {
                            const entry_line = @This().textCleanLine(raw_entry_line, text_has_comments);
                            if (entry_line.len == 0) continue;
                            if (std.mem.eql(u8, entry_line, "}") or std.mem.eql(u8, entry_line, ">")) { if (entry_line[0] != expected_close) return error.UnexpectedToken; entry_closed = true; break; }
                            if (@This().textFieldValue(entry_line, "key")) |raw_key| { entry.key = try @This().textInt(i64, raw_key); continue; }
                            if (@This().textFieldValue(entry_line, "value")) |raw_value| { entry.value = blk: { const decoded = try @This().textUnquote(try self._pbzOwnedAllocator(allocator), raw_value); if (!pbz.validateUtf8(decoded)) return error.InvalidUtf8; break :blk decoded; }; continue; }
                            return error.UnknownField;
                        }
                        if (!entry_closed) return error.UnexpectedEof;
                        try @This().appendOrReplaceMapEntry_by_i64(allocator, &by_i64_list, entry);
                        continue;
                    }
                    if (@This().textBlockField(line, "by_u64") or @This().textBlockField(line, "byU64")) {
                        var entry = by_u64Entry{};
                        const expected_close: u8 = if (std.mem.endsWith(u8, line, "{")) '}' else '>';
                        var entry_closed = false;
                        while (lines.next()) |raw_entry_line| {
                            const entry_line = @This().textCleanLine(raw_entry_line, text_has_comments);
                            if (entry_line.len == 0) continue;
                            if (std.mem.eql(u8, entry_line, "}") or std.mem.eql(u8, entry_line, ">")) { if (entry_line[0] != expected_close) return error.UnexpectedToken; entry_closed = true; break; }
                            if (@This().textFieldValue(entry_line, "key")) |raw_key| { entry.key = try @This().textInt(u64, raw_key); continue; }
                            if (@This().textFieldValue(entry_line, "value")) |raw_value| { entry.value = blk: { const decoded = try @This().textUnquote(try self._pbzOwnedAllocator(allocator), raw_value); if (!pbz.validateUtf8(decoded)) return error.InvalidUtf8; break :blk decoded; }; continue; }
                            return error.UnknownField;
                        }
                        if (!entry_closed) return error.UnexpectedEof;
                        try @This().appendOrReplaceMapEntry_by_u64(allocator, &by_u64_list, entry);
                        continue;
                    }
                    if (try @This().textUnknownField(allocator, line)) |raw| { try pbz.wire.appendOwnedRawField(allocator, &_unknown_fields_list, raw); continue; }
                    if (try @This().textUnknownGroup(allocator, line, &lines, text_has_comments)) |raw| { try pbz.wire.appendOwnedRawField(allocator, &_unknown_fields_list, raw); continue; }
                    return error.UnknownField;
                }
                self.by_int = .empty;
                try self.by_int.ensureUnusedCapacity(allocator, by_int_list.items.len);
                for (by_int_list.items) |entry| self.by_int.putAssumeCapacityNoClobber(entry.key, entry.value);
                self.by_bool = .empty;
                try self.by_bool.ensureUnusedCapacity(allocator, by_bool_list.items.len);
                for (by_bool_list.items) |entry| self.by_bool.putAssumeCapacityNoClobber(entry.key, entry.value);
                self.by_i64 = .empty;
                try self.by_i64.ensureUnusedCapacity(allocator, by_i64_list.items.len);
                for (by_i64_list.items) |entry| self.by_i64.putAssumeCapacityNoClobber(entry.key, entry.value);
                self.by_u64 = .empty;
                try self.by_u64.ensureUnusedCapacity(allocator, by_u64_list.items.len);
                for (by_u64_list.items) |entry| self.by_u64.putAssumeCapacityNoClobber(entry.key, entry.value);
                self._unknown_fields = try pbz.wire.rawFieldListToOwnedSlice(allocator, &_unknown_fields_list);
                return self;
            }

            pub fn parseTextInitialized(allocator: std.mem.Allocator, text: []const u8) !@This() {
                var self = try @This().parseText(allocator, text);
                errdefer self.deinit(allocator);
                try self.validateRequiredRecursive(allocator);
                return self;
            }

            pub fn parseTextInitializedWithOptions(allocator: std.mem.Allocator, text: []const u8, options: @This().TextParseOptions) !@This() {
                var self = try @This().parseTextWithOptions(allocator, text, options);
                errdefer self.deinit(allocator);
                try self.validateRequiredRecursive(allocator);
                return self;
            }

        };

    };

};
