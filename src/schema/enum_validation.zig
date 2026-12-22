const std = @import("std");
const schema = @import("../schema.zig");

pub fn validateValues(
    allocator: std.mem.Allocator,
    enumeration: *const schema.EnumDescriptor,
    allow_alias: bool,
) (std.mem.Allocator.Error || error{ DuplicateEnumValue, UnusedEnumAlias })!void {
    const values = enumeration.values.items;
    if (values.len < 2) {
        if (allow_alias) return error.UnusedEnumAlias;
        return;
    }

    var scratch = std.heap.stackFallback(1024, allocator);
    const temporary = scratch.get();
    const count = std.math.cast(u32, values.len) orelse return error.OutOfMemory;
    var names = std.StringHashMap(i32).init(temporary);
    defer names.deinit();
    try names.ensureTotalCapacity(count);
    var numbers = std.AutoHashMap(i32, void).init(temporary);
    defer numbers.deinit();
    try numbers.ensureTotalCapacity(count);

    var has_alias = false;
    var key_capacity: usize = 0;
    for (values) |value| {
        const name = names.getOrPutAssumeCapacity(value.name);
        if (name.found_existing) return error.DuplicateEnumValue;
        name.value_ptr.* = value.number;

        const number = numbers.getOrPutAssumeCapacity(value.number);
        if (number.found_existing and !allow_alias) return error.DuplicateEnumValue;
        has_alias = has_alias or number.found_existing;
        key_capacity = std.math.add(usize, key_capacity, value.name.len) catch return error.OutOfMemory;
    }
    if (allow_alias and !has_alias) return error.UnusedEnumAlias;

    names.clearRetainingCapacity();
    const keys = try temporary.alloc(u8, key_capacity);
    defer temporary.free(keys);
    var offset: usize = 0;
    for (values) |value| {
        const key = schema.enumValueCanonicalKeyInto(enumeration.name, value.name, keys[offset..]);
        offset += key.len;
        const entry = names.getOrPutAssumeCapacity(key);
        if (entry.found_existing and entry.value_ptr.* != value.number) return error.DuplicateEnumValue;
        entry.value_ptr.* = value.number;
    }
}
