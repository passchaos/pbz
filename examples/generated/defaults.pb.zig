const std = @import("std");
const pbz = @import("pbz");

pub const proto_package = "demo.defaults";
pub const proto_syntax = "proto2";
const pbz_generated_file = @This();

/// Serialized google.protobuf.FileDescriptorProto for this generated file.
/// Use decodeFileDescriptor() to build registry/reflection metadata.
pub const file_descriptor_proto = [_]u8{
    0x0a, 0x0e, 0x64, 0x65, 0x66, 0x61, 0x75, 0x6c, 0x74, 0x73, 0x2e, 0x70,
    0x72, 0x6f, 0x74, 0x6f, 0x12, 0x0d, 0x64, 0x65, 0x6d, 0x6f, 0x2e, 0x64,
    0x65, 0x66, 0x61, 0x75, 0x6c, 0x74, 0x73, 0x22, 0xa6, 0x02, 0x0a, 0x08,
    0x44, 0x65, 0x66, 0x61, 0x75, 0x6c, 0x74, 0x73, 0x12, 0x18, 0x0a, 0x05,
    0x63, 0x6f, 0x75, 0x6e, 0x74, 0x18, 0x01, 0x20, 0x01, 0x28, 0x05, 0x3a,
    0x02, 0x34, 0x32, 0x52, 0x05, 0x63, 0x6f, 0x75, 0x6e, 0x74, 0x12, 0x31,
    0x0a, 0x09, 0x6d, 0x61, 0x78, 0x5f, 0x63, 0x6f, 0x75, 0x6e, 0x74, 0x18,
    0x02, 0x20, 0x01, 0x28, 0x04, 0x3a, 0x14, 0x31, 0x38, 0x34, 0x34, 0x36,
    0x37, 0x34, 0x34, 0x30, 0x37, 0x33, 0x37, 0x30, 0x39, 0x35, 0x35, 0x31,
    0x36, 0x31, 0x35, 0x52, 0x08, 0x6d, 0x61, 0x78, 0x43, 0x6f, 0x75, 0x6e,
    0x74, 0x12, 0x1e, 0x0a, 0x07, 0x65, 0x6e, 0x61, 0x62, 0x6c, 0x65, 0x64,
    0x18, 0x03, 0x20, 0x01, 0x28, 0x08, 0x3a, 0x04, 0x74, 0x72, 0x75, 0x65,
    0x52, 0x07, 0x65, 0x6e, 0x61, 0x62, 0x6c, 0x65, 0x64, 0x12, 0x1f, 0x0a,
    0x05, 0x6c, 0x61, 0x62, 0x65, 0x6c, 0x18, 0x04, 0x20, 0x01, 0x28, 0x09,
    0x3a, 0x09, 0x68, 0x65, 0x6c, 0x6c, 0x6f, 0x0a, 0x7a, 0x69, 0x67, 0x52,
    0x05, 0x6c, 0x61, 0x62, 0x65, 0x6c, 0x12, 0x1a, 0x0a, 0x03, 0x72, 0x61,
    0x77, 0x18, 0x05, 0x20, 0x01, 0x28, 0x0c, 0x3a, 0x08, 0x5c, 0x30, 0x30,
    0x31, 0x5c, 0x30, 0x30, 0x32, 0x52, 0x03, 0x72, 0x61, 0x77, 0x12, 0x32,
    0x0a, 0x04, 0x6d, 0x6f, 0x64, 0x65, 0x18, 0x06, 0x20, 0x01, 0x28, 0x0e,
    0x32, 0x13, 0x2e, 0x64, 0x65, 0x6d, 0x6f, 0x2e, 0x64, 0x65, 0x66, 0x61,
    0x75, 0x6c, 0x74, 0x73, 0x2e, 0x4d, 0x6f, 0x64, 0x65, 0x3a, 0x09, 0x4d,
    0x4f, 0x44, 0x45, 0x5f, 0x42, 0x45, 0x54, 0x41, 0x52, 0x04, 0x6d, 0x6f,
    0x64, 0x65, 0x12, 0x19, 0x0a, 0x05, 0x72, 0x61, 0x74, 0x69, 0x6f, 0x18,
    0x07, 0x20, 0x01, 0x28, 0x02, 0x3a, 0x03, 0x69, 0x6e, 0x66, 0x52, 0x05,
    0x72, 0x61, 0x74, 0x69, 0x6f, 0x12, 0x21, 0x0a, 0x09, 0x6e, 0x65, 0x67,
    0x5f, 0x72, 0x61, 0x74, 0x69, 0x6f, 0x18, 0x08, 0x20, 0x01, 0x28, 0x01,
    0x3a, 0x04, 0x2d, 0x69, 0x6e, 0x66, 0x52, 0x08, 0x6e, 0x65, 0x67, 0x52,
    0x61, 0x74, 0x69, 0x6f, 0x2a, 0x37, 0x0a, 0x04, 0x4d, 0x6f, 0x64, 0x65,
    0x12, 0x10, 0x0a, 0x0c, 0x4d, 0x4f, 0x44, 0x45, 0x5f, 0x55, 0x4e, 0x4b,
    0x4e, 0x4f, 0x57, 0x4e, 0x10, 0x00, 0x12, 0x0e, 0x0a, 0x0a, 0x4d, 0x4f,
    0x44, 0x45, 0x5f, 0x41, 0x4c, 0x50, 0x48, 0x41, 0x10, 0x01, 0x12, 0x0d,
    0x0a, 0x09, 0x4d, 0x4f, 0x44, 0x45, 0x5f, 0x42, 0x45, 0x54, 0x41, 0x10,
    0x02,
};
/// Decode the embedded FileDescriptorProto. The caller owns the result and
/// must call deinit() on it.
pub fn decodeFileDescriptor(allocator: std.mem.Allocator) !pbz.schema.FileDescriptor {
    return pbz.decodeFileDescriptorProto(allocator, &file_descriptor_proto);
}

pub const pbz_format_file: pbz.format.GeneratedFile = .{
    .name = "defaults.proto",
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
    pub const defaults = struct {
        pub const Mode = enum(i32) {
            MODE_UNKNOWN = 0,
            MODE_ALPHA = 1,
            MODE_BETA = 2,
            pub fn fromInt(value: i32) ?@This() {
                return switch (value) {
                    0 => .MODE_UNKNOWN,
                    1 => .MODE_ALPHA,
                    2 => .MODE_BETA,
                    else => null,
                };
            }
            pub fn toInt(self: @This()) i32 {
                return @intFromEnum(self);
            }
            pub fn protoName(self: @This()) []const u8 {
                return switch (self) {
                    .MODE_UNKNOWN => "MODE_UNKNOWN",
                    .MODE_ALPHA => "MODE_ALPHA",
                    .MODE_BETA => "MODE_BETA",
                };
            }
            pub fn fromName(name: []const u8) ?@This() {
                if (std.mem.eql(u8, name, "MODE_UNKNOWN")) return .MODE_UNKNOWN;
                if (std.mem.eql(u8, name, "MODE_ALPHA")) return .MODE_ALPHA;
                if (std.mem.eql(u8, name, "MODE_BETA")) return .MODE_BETA;
                return null;
            }
            pub fn jsonParse(value: pbz.json.Value) !@This() {
                return switch (value) {
                    .string => |name| fromName(name) orelse error.InvalidEnumValue,
                    .integer => |number| fromInt(std.math.cast(i32, number) orelse return error.Overflow) orelse error.InvalidEnumValue,
                    .number_string => |text| fromInt(try std.fmt.parseInt(i32, text, 10)) orelse error.InvalidEnumValue,
                    else => error.TypeMismatch,
                };
            }
            pub fn textParse(value: []const u8) !@This() {
                if (fromName(value)) |known| return known;
                return fromInt(try std.fmt.parseInt(i32, value, 10)) orelse error.InvalidEnumValue;
            }
            pub fn textFormat(self: @This(), writer: *std.Io.Writer) !void {
                try writer.writeAll(self.protoName());
            }
            pub fn jsonStringify(self: @This(), writer: *std.Io.Writer) !void {
                try std.json.Stringify.value(self.protoName(), .{}, writer);
            }
            /// Look up this enum's descriptor in a decoded file descriptor.
            pub fn descriptor(file: *const pbz.schema.FileDescriptor) ?*const pbz.schema.EnumDescriptor {
                return file.findEnumDeep(".demo.defaults.Mode");
            }

        };

        pub const Defaults = struct {
            pub const count_number = 1;
            pub const max_count_number = 2;
            pub const enabled_number = 3;
            pub const label_number = 4;
            pub const raw_number = 5;
            pub const mode_number = 6;
            pub const ratio_number = 7;
            pub const neg_ratio_number = 8;

            pub const count_field = struct {
                pub const number = 1;
                pub const name = "count";
                pub const json_name = "count";
                pub const cardinality = "optional";
                pub const kind = "int32";
                pub const type_name = "int32";
                pub const zig_type = "i32";
                pub const has_type_ref = false;
                pub const type_ref = void;
                pub const has_enum_ref = false;
                pub const enum_ref = void;
                pub const has_presence = true;
                pub const default_value = "42";
                pub const is_packed = false;
            };
            pub const max_count_field = struct {
                pub const number = 2;
                pub const name = "max_count";
                pub const json_name = "maxCount";
                pub const cardinality = "optional";
                pub const kind = "uint64";
                pub const type_name = "uint64";
                pub const zig_type = "u64";
                pub const has_type_ref = false;
                pub const type_ref = void;
                pub const has_enum_ref = false;
                pub const enum_ref = void;
                pub const has_presence = true;
                pub const default_value = "18446744073709551615";
                pub const is_packed = false;
            };
            pub const enabled_field = struct {
                pub const number = 3;
                pub const name = "enabled";
                pub const json_name = "enabled";
                pub const cardinality = "optional";
                pub const kind = "bool";
                pub const type_name = "bool";
                pub const zig_type = "bool";
                pub const has_type_ref = false;
                pub const type_ref = void;
                pub const has_enum_ref = false;
                pub const enum_ref = void;
                pub const has_presence = true;
                pub const default_value = "true";
                pub const is_packed = false;
            };
            pub const label_field = struct {
                pub const number = 4;
                pub const name = "label";
                pub const json_name = "label";
                pub const cardinality = "optional";
                pub const kind = "string";
                pub const type_name = "string";
                pub const zig_type = "[]const u8";
                pub const has_type_ref = false;
                pub const type_ref = void;
                pub const has_enum_ref = false;
                pub const enum_ref = void;
                pub const has_presence = true;
                pub const default_value = "hello\nzig";
                pub const is_packed = false;
            };
            pub const raw_field = struct {
                pub const number = 5;
                pub const name = "raw";
                pub const json_name = "raw";
                pub const cardinality = "optional";
                pub const kind = "bytes";
                pub const type_name = "bytes";
                pub const zig_type = "[]const u8";
                pub const has_type_ref = false;
                pub const type_ref = void;
                pub const has_enum_ref = false;
                pub const enum_ref = void;
                pub const has_presence = true;
                pub const default_value = "\x01\x02";
                pub const is_packed = false;
            };
            pub const mode_field = struct {
                pub const number = 6;
                pub const name = "mode";
                pub const json_name = "mode";
                pub const cardinality = "optional";
                pub const kind = "enum";
                pub const type_name = "demo.defaults.Mode";
                pub const zig_type = "i32";
                pub const has_type_ref = false;
                pub const type_ref = void;
                pub const has_enum_ref = true;
                pub const enum_ref = Mode;
                pub const has_presence = true;
                pub const default_value = "2";
                pub const is_packed = false;
            };
            pub const ratio_field = struct {
                pub const number = 7;
                pub const name = "ratio";
                pub const json_name = "ratio";
                pub const cardinality = "optional";
                pub const kind = "float";
                pub const type_name = "float";
                pub const zig_type = "f32";
                pub const has_type_ref = false;
                pub const type_ref = void;
                pub const has_enum_ref = false;
                pub const enum_ref = void;
                pub const has_presence = true;
                pub const default_value = "inf";
                pub const is_packed = false;
            };
            pub const neg_ratio_field = struct {
                pub const number = 8;
                pub const name = "neg_ratio";
                pub const json_name = "negRatio";
                pub const cardinality = "optional";
                pub const kind = "double";
                pub const type_name = "double";
                pub const zig_type = "f64";
                pub const has_type_ref = false;
                pub const type_ref = void;
                pub const has_enum_ref = false;
                pub const enum_ref = void;
                pub const has_presence = true;
                pub const default_value = "-inf";
                pub const is_packed = false;
            };

            /// Look up this message's descriptor in a decoded file descriptor.
            pub fn descriptor(file: *const pbz.schema.FileDescriptor) ?*const pbz.schema.MessageDescriptor {
                return file.findMessageDeep(".demo.defaults.Defaults");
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

            count: i32 = 42,
            has_count: bool = false,
            max_count: u64 = 18446744073709551615,
            has_max_count: bool = false,
            enabled: bool = true,
            has_enabled: bool = false,
            label: []const u8 = "hello\nzig",
            has_label: bool = false,
            raw: []const u8 = "\x01\x02",
            has_raw: bool = false,
            mode: i32 = 2,
            has_mode: bool = false,
            ratio: f32 = std.math.inf(f32),
            has_ratio: bool = false,
            neg_ratio: f64 = -std.math.inf(f64),
            has_neg_ratio: bool = false,
            _json_arena: ?*std.heap.ArenaAllocator = null,
            _unknown_fields: []const []const u8 = &.{},

            pub fn init() @This() {
                return .{};
            }

            pub fn deinit(self: *@This(), allocator: std.mem.Allocator) void {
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
                out.count = self.count;
                out.has_count = self.has_count;
                out.max_count = self.max_count;
                out.has_max_count = self.has_max_count;
                out.enabled = self.enabled;
                out.has_enabled = self.has_enabled;
                out.label = try owned_allocator.dupe(u8, self.label);
                out.has_label = self.has_label;
                out.raw = try owned_allocator.dupe(u8, self.raw);
                out.has_raw = self.has_raw;
                out.mode = self.mode;
                out.has_mode = self.has_mode;
                out.ratio = self.ratio;
                out.has_ratio = self.has_ratio;
                out.neg_ratio = self.neg_ratio;
                out.has_neg_ratio = self.has_neg_ratio;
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
                if (self.has_label) _pbz_owned_total += self.label.len;
                if (self.has_raw) _pbz_owned_total += self.raw.len;
                var _pbz_owned_block = pbz.wire.OwnedBlock.init(if (_pbz_owned_total == 0) &.{} else try _pbz_owned_allocator.alloc(u8, _pbz_owned_total));
                if (self.has_label) self.label = _pbz_owned_block.take(self.label);
                if (self.has_raw) self.raw = _pbz_owned_block.take(self.raw);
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


            pub fn labelFieldView(bytes: []const u8) !?[]const u8 {
                return try pbz.wire.bytesFieldView(bytes, 4);
            }

            pub fn labelFieldSlices(header: *[20]u8, value: []const u8) !pbz.wire.BorrowedFieldSlices {
                return pbz.wire.lengthDelimitedFieldSlicesAssumeValid(header, 4, value);
            }

            pub fn labelStringView(bytes: []const u8) !?[]const u8 {
                return try labelFieldView(bytes);
            }

            pub fn labelStringSlices(header: *[20]u8, value: []const u8) !pbz.wire.BorrowedFieldSlices {
                return try labelFieldSlices(header, value);
            }

            pub fn rawFieldView(bytes: []const u8) !?[]const u8 {
                return try pbz.wire.bytesFieldView(bytes, 5);
            }

            pub fn rawFieldSlices(header: *[20]u8, value: []const u8) !pbz.wire.BorrowedFieldSlices {
                return pbz.wire.lengthDelimitedFieldSlicesAssumeValid(header, 5, value);
            }

            pub fn rawBytesView(bytes: []const u8) !?[]const u8 {
                return try rawFieldView(bytes);
            }

            pub fn rawBytesSlices(header: *[20]u8, value: []const u8) !pbz.wire.BorrowedFieldSlices {
                return try rawFieldSlices(header, value);
            }


            // no same-file extension accessors

            /// Merge other into self. String/bytes payloads, raw message payloads,
            /// and map keys/values are deep-copied, so other remains independently valid.
            pub fn mergeFrom(self: *@This(), allocator: std.mem.Allocator, other: @This()) anyerror!void {
                const _pbz_owned_allocator = try self._pbzOwnedAllocator(allocator);
                if (other.has_count) { self.count = other.count; self.has_count = true; }
                if (other.has_max_count) { self.max_count = other.max_count; self.has_max_count = true; }
                if (other.has_enabled) { self.enabled = other.enabled; self.has_enabled = true; }
                if (other.has_label) { self.label = try pbz.wire.dupeBytes(_pbz_owned_allocator,other.label); self.has_label = true; }
                if (other.has_raw) { self.raw = try pbz.wire.dupeBytes(_pbz_owned_allocator,other.raw); self.has_raw = true; }
                if (other.has_mode) { self.mode = other.mode; self.has_mode = true; }
                if (other.has_ratio) { self.ratio = other.ratio; self.has_ratio = true; }
                if (other.has_neg_ratio) { self.neg_ratio = other.neg_ratio; self.has_neg_ratio = true; }
                try pbz.wire.appendRawFieldsClone(allocator, &self._unknown_fields, other._unknown_fields);
            }

            pub fn encodedSize(self: @This()) usize {
                var size: usize = 0;
                if (self.has_count) size += 1 + pbz.wire.encodedVarintSize(@as(u64, @bitCast(@as(i64, self.count))));
                if (self.has_max_count) size += 1 + pbz.wire.encodedVarintSize(self.max_count);
                if (self.has_enabled) size += 1 + (if (self.enabled) @as(usize, 1) else @as(usize, 1));
                if (self.has_label) size += 1 + pbz.wire.encodedVarintSize(self.label.len) + self.label.len;
                if (self.has_raw) size += 1 + pbz.wire.encodedVarintSize(self.raw.len) + self.raw.len;
                if (self.has_mode) size += 1 + pbz.wire.encodedVarintSize(@as(u64, @bitCast(@as(i64, self.mode))));
                if (self.has_ratio) size += 1 + 4;
                if (self.has_neg_ratio) size += 1 + 8;
                for (self._unknown_fields) |raw| size += raw.len;
                return size;
            }

            pub fn writeTo(self: @This(), w: *pbz.Writer) anyerror!void {
                if (self.has_count) try w.writeInt32(1, self.count);
                if (self.has_max_count) try w.writeUInt64(2, self.max_count);
                if (self.has_enabled) try w.writeBool(3, self.enabled);
                if (self.has_label) try w.writeString(4, self.label);
                if (self.has_raw) try w.writeBytes(5, self.raw);
                if (self.has_mode) try w.writeInt32(6, self.mode);
                if (self.has_ratio) try w.writeFloat(7, self.ratio);
                if (self.has_neg_ratio) try w.writeDouble(8, self.neg_ratio);
                for (self._unknown_fields) |raw| try w.appendSlice(raw);
            }

            pub fn writeToAssumeCapacity(self: @This(), w: *pbz.Writer) anyerror!void {
                if (self.has_count) w.writeInt32AssumeCapacity(1, self.count);
                if (self.has_max_count) w.writeUInt64AssumeCapacity(2, self.max_count);
                if (self.has_enabled) w.writeBoolAssumeCapacity(3, self.enabled);
                if (self.has_label) w.writeStringAssumeCapacity(4, self.label);
                if (self.has_raw) w.writeBytesAssumeCapacity(5, self.raw);
                if (self.has_mode) w.writeInt32AssumeCapacity(6, self.mode);
                if (self.has_ratio) w.writeFloatAssumeCapacity(7, self.ratio);
                if (self.has_neg_ratio) w.writeDoubleAssumeCapacity(8, self.neg_ratio);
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
                if (self.has_count) { buffer[index] = 8; index += 1; pbz.wire.writeDirectScalarVarintToSlice(buffer, &index, @as(u64, @bitCast(@as(i64, self.count)))); }
                if (self.has_max_count) { buffer[index] = 16; index += 1; pbz.wire.writeDirectScalarVarintToSlice(buffer, &index, self.max_count); }
                if (self.has_enabled) { buffer[index] = 24; index += 1; buffer[index] = if (self.enabled) 1 else 0; index += 1; }
                if (self.has_label) { buffer[index] = 34; index += 1; pbz.wire.writeVarintToSlice(buffer, &index, self.label.len); pbz.wire.copyBytes(buffer[index..][0..self.label.len], self.label); index += self.label.len; }
                if (self.has_raw) { buffer[index] = 42; index += 1; pbz.wire.writeVarintToSlice(buffer, &index, self.raw.len); pbz.wire.copyBytes(buffer[index..][0..self.raw.len], self.raw); index += self.raw.len; }
                if (self.has_mode) { buffer[index] = 48; index += 1; if (self.mode > 0 and self.mode < 0x80) { buffer[index] = @intCast(self.mode); index += 1; } else pbz.wire.writeVarintToSlice(buffer, &index, @as(u64, @bitCast(@as(i64, self.mode)))); }
                if (self.has_ratio) { buffer[index] = 61; index += 1; pbz.wire.writeRawLittleToSlice(u32, buffer, &index, @bitCast(self.ratio)); }
                if (self.has_neg_ratio) { buffer[index] = 65; index += 1; pbz.wire.writeRawLittleToSlice(u64, buffer, &index, @bitCast(self.neg_ratio)); }
                for (self._unknown_fields) |raw| { @memcpy(buffer[index..][0..raw.len], raw); index += raw.len; }
                return buffer[0..index];
            }

            /// Like encodeIntoAssumeCapacity, but skips UTF-8 validation. The caller
            /// must guarantee that all string fields contain valid UTF-8.
            pub fn encodeIntoAssumeCapacityTrustedUtf8(self: @This(), buffer: []u8) ![]u8 {
                var index: usize = 0;
                if (self.has_count) { buffer[index] = 8; index += 1; pbz.wire.writeDirectScalarVarintToSlice(buffer, &index, @as(u64, @bitCast(@as(i64, self.count)))); }
                if (self.has_max_count) { buffer[index] = 16; index += 1; pbz.wire.writeDirectScalarVarintToSlice(buffer, &index, self.max_count); }
                if (self.has_enabled) { buffer[index] = 24; index += 1; buffer[index] = if (self.enabled) 1 else 0; index += 1; }
                if (self.has_label) { buffer[index] = 34; index += 1; pbz.wire.writeVarintToSlice(buffer, &index, self.label.len); pbz.wire.copyBytes(buffer[index..][0..self.label.len], self.label); index += self.label.len; }
                if (self.has_raw) { buffer[index] = 42; index += 1; pbz.wire.writeVarintToSlice(buffer, &index, self.raw.len); pbz.wire.copyBytes(buffer[index..][0..self.raw.len], self.raw); index += self.raw.len; }
                if (self.has_mode) { buffer[index] = 48; index += 1; if (self.mode > 0 and self.mode < 0x80) { buffer[index] = @intCast(self.mode); index += 1; } else pbz.wire.writeVarintToSlice(buffer, &index, @as(u64, @bitCast(@as(i64, self.mode)))); }
                if (self.has_ratio) { buffer[index] = 61; index += 1; pbz.wire.writeRawLittleToSlice(u32, buffer, &index, @bitCast(self.ratio)); }
                if (self.has_neg_ratio) { buffer[index] = 65; index += 1; pbz.wire.writeRawLittleToSlice(u64, buffer, &index, @bitCast(self.neg_ratio)); }
                for (self._unknown_fields) |raw| { @memcpy(buffer[index..][0..raw.len], raw); index += raw.len; }
                return buffer[0..index];
            }

            pub fn writeDeterministicTo(self: @This(), allocator: std.mem.Allocator, w: *pbz.Writer) anyerror!void {
                if (self.has_count) try w.writeInt32(1, self.count);
                if (self.has_max_count) try w.writeUInt64(2, self.max_count);
                if (self.has_enabled) try w.writeBool(3, self.enabled);
                if (self.has_label) try w.writeString(4, self.label);
                if (self.has_raw) try w.writeBytes(5, self.raw);
                if (self.has_mode) try w.writeInt32(6, self.mode);
                if (self.has_ratio) try w.writeFloat(7, self.ratio);
                if (self.has_neg_ratio) try w.writeDouble(8, self.neg_ratio);
                try pbz.wire.writeRawFieldsDeterministic(allocator, self._unknown_fields, w);
            }

            pub fn writeDeterministicToAssumeCapacity(self: @This(), allocator: std.mem.Allocator, w: *pbz.Writer) anyerror!void {
                if (self.has_count) w.writeInt32AssumeCapacity(1, self.count);
                if (self.has_max_count) w.writeUInt64AssumeCapacity(2, self.max_count);
                if (self.has_enabled) w.writeBoolAssumeCapacity(3, self.enabled);
                if (self.has_label) w.writeStringAssumeCapacity(4, self.label);
                if (self.has_raw) w.writeBytesAssumeCapacity(5, self.raw);
                if (self.has_mode) w.writeInt32AssumeCapacity(6, self.mode);
                if (self.has_ratio) w.writeFloatAssumeCapacity(7, self.ratio);
                if (self.has_neg_ratio) w.writeDoubleAssumeCapacity(8, self.neg_ratio);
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
                        1 => { self.count = try r.readInt32(); self.has_count = true; },
                        2 => { self.max_count = try r.readUInt64(); self.has_max_count = true; },
                        3 => { self.enabled = try r.readBool(); self.has_enabled = true; },
                        4 => { self.label = try r.readBytes(); self.has_label = true; },
                        5 => { self.raw = try r.readBytes(); self.has_raw = true; },
                        6 => { const value = try r.readInt32(); if (!@This().enumKnown(value, &.{0, 1, 2})) { try pbz.wire.appendConsumedRawField(allocator, &_unknown_fields_list, r, r.lastTagStart()); } else { self.mode = value; self.has_mode = true; } },
                        7 => { self.ratio = try r.readFloat(); self.has_ratio = true; },
                        8 => { self.neg_ratio = try r.readDouble(); self.has_neg_ratio = true; },
                        else => try pbz.wire.appendSkippedRawField(allocator, &_unknown_fields_list, r, r.lastTagStart(), tag),
                    }
                }
                self._unknown_fields = try pbz.wire.rawFieldListToOwnedSlice(allocator, &_unknown_fields_list);
                return self;
            }

            fn decodeAcceptsTag(tag: pbz.wire.Tag) bool {
                return switch (tag.number) {
                    1 => tag.wire_type == .varint,
                    2 => tag.wire_type == .varint,
                    3 => tag.wire_type == .varint,
                    4 => tag.wire_type == .length_delimited,
                    5 => tag.wire_type == .length_delimited,
                    6 => tag.wire_type == .varint,
                    7 => tag.wire_type == .fixed32,
                    8 => tag.wire_type == .fixed64,
                    else => true,
                };
            }


            /// Decode into an existing message, reusing repeated/map storage.
            /// String/bytes fields still borrow the input slice.
            pub fn decodeReuse(self: *@This(), allocator: std.mem.Allocator, bytes: []const u8) !void {
                pbz.wire.clearRawFields(allocator, &self._unknown_fields);
                if (self._json_arena) |arena| { _ = arena.reset(.retain_capacity); }
                self.count = 42;
                self.has_count = false;
                self.max_count = 18446744073709551615;
                self.has_max_count = false;
                self.enabled = true;
                self.has_enabled = false;
                self.label = "hello\nzig";
                self.has_label = false;
                self.raw = "\x01\x02";
                self.has_raw = false;
                self.mode = 2;
                self.has_mode = false;
                self.ratio = std.math.inf(f32);
                self.has_ratio = false;
                self.neg_ratio = -std.math.inf(f64);
                self.has_neg_ratio = false;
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
                        1 => { self.count = try r.readInt32(); self.has_count = true; },
                        2 => { self.max_count = try r.readUInt64(); self.has_max_count = true; },
                        3 => { self.enabled = try r.readBool(); self.has_enabled = true; },
                        4 => { self.label = try r.readBytes(); self.has_label = true; },
                        5 => { self.raw = try r.readBytes(); self.has_raw = true; },
                        6 => { const value = try r.readInt32(); if (!@This().enumKnown(value, &.{0, 1, 2})) { try pbz.wire.appendConsumedRawField(allocator, &_unknown_fields_list, r, r.lastTagStart()); } else { self.mode = value; self.has_mode = true; } },
                        7 => { self.ratio = try r.readFloat(); self.has_ratio = true; },
                        8 => { self.neg_ratio = try r.readDouble(); self.has_neg_ratio = true; },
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
                if (self.has_count or options.always_print_primitive_fields) {
                    try writer.writeAll(if (first) "\"count\":" else ",\"count\":"); first = false;
                    const value = self.count;
                    try writer.print("{d}", .{value});
                }
                if (self.has_max_count or options.always_print_primitive_fields) {
                    try writer.writeAll(if (options.preserve_proto_field_names) (if (first) "\"max_count\":" else ",\"max_count\":") else (if (first) "\"maxCount\":" else ",\"maxCount\":")); first = false;
                    const value = self.max_count;
                    try writer.print("\"{d}\"", .{value});
                }
                if (self.has_enabled or options.always_print_primitive_fields) {
                    try writer.writeAll(if (first) "\"enabled\":" else ",\"enabled\":"); first = false;
                    const value = self.enabled;
                    try writer.writeAll(if (value) "true" else "false");
                }
                if (self.has_label or options.always_print_primitive_fields) {
                    try writer.writeAll(if (first) "\"label\":" else ",\"label\":"); first = false;
                    const value = self.label;
                    try @This().jsonWriteString(writer, value);
                }
                if (self.has_raw or options.always_print_primitive_fields) {
                    try writer.writeAll(if (first) "\"raw\":" else ",\"raw\":"); first = false;
                    const value = self.raw;
                    try writer.writeByte('"'); try std.base64.standard.Encoder.encodeWriter(writer, value); try writer.writeByte('"');
                }
                if (self.has_mode or options.always_print_primitive_fields) {
                    try writer.writeAll(if (first) "\"mode\":" else ",\"mode\":"); first = false;
                    const value = self.mode;
                    try @This().jsonWriteEnum(writer, value, &.{"MODE_UNKNOWN", "MODE_ALPHA", "MODE_BETA"}, &.{0, 1, 2}, options.enum_as_name);
                }
                if (self.has_ratio or options.always_print_primitive_fields) {
                    try writer.writeAll(if (first) "\"ratio\":" else ",\"ratio\":"); first = false;
                    const value = self.ratio;
                    if (std.math.isNan(value)) try writer.writeAll("\"NaN\"") else if (std.math.isPositiveInf(value)) try writer.writeAll("\"Infinity\"") else if (std.math.isNegativeInf(value)) try writer.writeAll("\"-Infinity\"") else try writer.print("{d}", .{value});
                }
                if (self.has_neg_ratio or options.always_print_primitive_fields) {
                    try writer.writeAll(if (options.preserve_proto_field_names) (if (first) "\"neg_ratio\":" else ",\"neg_ratio\":") else (if (first) "\"negRatio\":" else ",\"negRatio\":")); first = false;
                    const value = self.neg_ratio;
                    if (std.math.isNan(value)) try writer.writeAll("\"NaN\"") else if (std.math.isPositiveInf(value)) try writer.writeAll("\"Infinity\"") else if (std.math.isNegativeInf(value)) try writer.writeAll("\"-Infinity\"") else try writer.print("{d}", .{value});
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
                var _pbz_seen = std.StaticBitSet(8).initEmpty();
                _ = &_pbz_seen;
                var it = object.iterator();
                while (it.next()) |entry| {
                    const key = entry.key;
                    const value = entry.value;
                    if (value == .null) {
                        if (key.len == 5 and std.mem.eql(u8, key, "count")) {
                            if (_pbz_seen.isSet(0)) return error.DuplicateField;
                            _pbz_seen.set(0);
                            self.count = 42;
                            self.has_count = false;
                            continue;
                        }
                        if (key.len == 9 and std.mem.eql(u8, key, "max_count") or key.len == 8 and std.mem.eql(u8, key, "maxCount")) {
                            if (_pbz_seen.isSet(1)) return error.DuplicateField;
                            _pbz_seen.set(1);
                            self.max_count = 18446744073709551615;
                            self.has_max_count = false;
                            continue;
                        }
                        if (key.len == 7 and std.mem.eql(u8, key, "enabled")) {
                            if (_pbz_seen.isSet(2)) return error.DuplicateField;
                            _pbz_seen.set(2);
                            self.enabled = true;
                            self.has_enabled = false;
                            continue;
                        }
                        if (key.len == 5 and std.mem.eql(u8, key, "label")) {
                            if (_pbz_seen.isSet(3)) return error.DuplicateField;
                            _pbz_seen.set(3);
                            self.label = "hello\nzig";
                            self.has_label = false;
                            continue;
                        }
                        if (key.len == 3 and std.mem.eql(u8, key, "raw")) {
                            if (_pbz_seen.isSet(4)) return error.DuplicateField;
                            _pbz_seen.set(4);
                            self.raw = "\x01\x02";
                            self.has_raw = false;
                            continue;
                        }
                        if (key.len == 4 and std.mem.eql(u8, key, "mode")) {
                            if (_pbz_seen.isSet(5)) return error.DuplicateField;
                            _pbz_seen.set(5);
                            self.mode = 2;
                            self.has_mode = false;
                            continue;
                        }
                        if (key.len == 5 and std.mem.eql(u8, key, "ratio")) {
                            if (_pbz_seen.isSet(6)) return error.DuplicateField;
                            _pbz_seen.set(6);
                            self.ratio = std.math.inf(f32);
                            self.has_ratio = false;
                            continue;
                        }
                        if (key.len == 9 and std.mem.eql(u8, key, "neg_ratio") or key.len == 8 and std.mem.eql(u8, key, "negRatio")) {
                            if (_pbz_seen.isSet(7)) return error.DuplicateField;
                            _pbz_seen.set(7);
                            self.neg_ratio = -std.math.inf(f64);
                            self.has_neg_ratio = false;
                            continue;
                        }
                        if (options.ignore_unknown_fields) continue;
                        return error.UnknownField;
                    }
                    if (key.len == 5 and std.mem.eql(u8, key, "count")) {
                        if (_pbz_seen.isSet(0)) return error.DuplicateField;
                        _pbz_seen.set(0);
                        self.count = try @This().jsonInt(i32, value);
                        self.has_count = true;
                        continue;
                    }
                    if (key.len == 9 and std.mem.eql(u8, key, "max_count") or key.len == 8 and std.mem.eql(u8, key, "maxCount")) {
                        if (_pbz_seen.isSet(1)) return error.DuplicateField;
                        _pbz_seen.set(1);
                        self.max_count = try @This().jsonInt(u64, value);
                        self.has_max_count = true;
                        continue;
                    }
                    if (key.len == 7 and std.mem.eql(u8, key, "enabled")) {
                        if (_pbz_seen.isSet(2)) return error.DuplicateField;
                        _pbz_seen.set(2);
                        self.enabled = try @This().jsonBool(value);
                        self.has_enabled = true;
                        continue;
                    }
                    if (key.len == 5 and std.mem.eql(u8, key, "label")) {
                        if (_pbz_seen.isSet(3)) return error.DuplicateField;
                        _pbz_seen.set(3);
                        self.label = try @This().jsonString(value);
                        self.has_label = true;
                        continue;
                    }
                    if (key.len == 3 and std.mem.eql(u8, key, "raw")) {
                        if (_pbz_seen.isSet(4)) return error.DuplicateField;
                        _pbz_seen.set(4);
                        self.raw = try @This().jsonBytes(arena_allocator, value);
                        self.has_raw = true;
                        continue;
                    }
                    if (key.len == 4 and std.mem.eql(u8, key, "mode")) {
                        if (_pbz_seen.isSet(5)) return error.DuplicateField;
                        _pbz_seen.set(5);
                        self.mode = @This().jsonEnum(value, &.{"MODE_UNKNOWN", "MODE_ALPHA", "MODE_BETA"}, &.{0, 1, 2}, true) catch |err| { if (options.ignore_unknown_fields) continue; return err; };
                        self.has_mode = true;
                        continue;
                    }
                    if (key.len == 5 and std.mem.eql(u8, key, "ratio")) {
                        if (_pbz_seen.isSet(6)) return error.DuplicateField;
                        _pbz_seen.set(6);
                        self.ratio = try @This().jsonFloat(f32, value);
                        self.has_ratio = true;
                        continue;
                    }
                    if (key.len == 9 and std.mem.eql(u8, key, "neg_ratio") or key.len == 8 and std.mem.eql(u8, key, "negRatio")) {
                        if (_pbz_seen.isSet(7)) return error.DuplicateField;
                        _pbz_seen.set(7);
                        self.neg_ratio = try @This().jsonFloat(f64, value);
                        self.has_neg_ratio = true;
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
                if (self.has_count) { try writer.writeAll("count: "); const value = self.count; try writer.print("{d}", .{value}); try writer.writeByte('\n'); }
                if (self.has_max_count) { try writer.writeAll("max_count: "); const value = self.max_count; try writer.print("{d}", .{value}); try writer.writeByte('\n'); }
                if (self.has_enabled) { try writer.writeAll("enabled: "); const value = self.enabled; try writer.writeAll(if (value) "true" else "false"); try writer.writeByte('\n'); }
                if (self.has_label) { try writer.writeAll("label: "); const value = self.label; try @This().textWriteQuotedBytes(value, writer); try writer.writeByte('\n'); }
                if (self.has_raw) { try writer.writeAll("raw: "); const value = self.raw; try @This().textWriteQuotedBytes(value, writer); try writer.writeByte('\n'); }
                if (self.has_mode) { try writer.writeAll("mode: "); const value = self.mode; try @This().textWriteEnum(writer, value, &.{"MODE_UNKNOWN", "MODE_ALPHA", "MODE_BETA"}, &.{0, 1, 2}, options.enum_as_name); try writer.writeByte('\n'); }
                if (self.has_ratio) { try writer.writeAll("ratio: "); const value = self.ratio; try writer.print("{d}", .{value}); try writer.writeByte('\n'); }
                if (self.has_neg_ratio) { try writer.writeAll("neg_ratio: "); const value = self.neg_ratio; try writer.print("{d}", .{value}); try writer.writeByte('\n'); }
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
                    if (@This().textFieldValue(line, "count")) |raw_value| {
                        self.count = try @This().textInt(i32, raw_value);
                        self.has_count = true;
                        continue;
                    }
                    if (@This().textFieldValue(line, "max_count") orelse @This().textFieldValue(line, "maxCount")) |raw_value| {
                        self.max_count = try @This().textInt(u64, raw_value);
                        self.has_max_count = true;
                        continue;
                    }
                    if (@This().textFieldValue(line, "enabled")) |raw_value| {
                        self.enabled = try @This().textBool(raw_value);
                        self.has_enabled = true;
                        continue;
                    }
                    if (@This().textFieldValue(line, "label")) |raw_value| {
                        self.label = try @This().textUnquote(try self._pbzOwnedAllocator(allocator), raw_value);
                        self.has_label = true;
                        continue;
                    }
                    if (@This().textFieldValue(line, "raw")) |raw_value| {
                        self.raw = try @This().textUnquote(try self._pbzOwnedAllocator(allocator), raw_value);
                        self.has_raw = true;
                        continue;
                    }
                    if (@This().textFieldValue(line, "mode")) |raw_value| {
                        self.mode = @This().textEnum(raw_value, &.{"MODE_UNKNOWN", "MODE_ALPHA", "MODE_BETA"}, &.{0, 1, 2}, true) catch |err| { if (options.ignore_unknown_fields) { continue; } return err; };
                        self.has_mode = true;
                        continue;
                    }
                    if (@This().textFieldValue(line, "ratio")) |raw_value| {
                        self.ratio = try @This().textFloat(f32, raw_value);
                        self.has_ratio = true;
                        continue;
                    }
                    if (@This().textFieldValue(line, "neg_ratio") orelse @This().textFieldValue(line, "negRatio")) |raw_value| {
                        self.neg_ratio = try @This().textFloat(f64, raw_value);
                        self.has_neg_ratio = true;
                        continue;
                    }
                    if (try @This().textUnknownField(allocator, line)) |raw| { try pbz.wire.appendOwnedRawField(allocator, &_unknown_fields_list, raw); continue; }
                    if (try @This().textUnknownGroup(allocator, line, &lines, text_has_comments)) |raw| { try pbz.wire.appendOwnedRawField(allocator, &_unknown_fields_list, raw); continue; }
                    return error.UnknownField;
                }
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
