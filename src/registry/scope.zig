const std = @import("std");
const schema = @import("../schema.zig");

pub fn messageScope(file: *const schema.FileDescriptor, target: *const schema.MessageDescriptor, buffer: []u8) ?[]const u8 {
    if (file.package.len > buffer.len) return null;
    @memcpy(buffer[0..file.package.len], file.package);
    const length = findMessageScope(file.messages.items, target, buffer, file.package.len) orelse return null;
    return buffer[0..length];
}

fn findMessageScope(
    messages: []const schema.MessageDescriptor,
    target: *const schema.MessageDescriptor,
    buffer: []u8,
    prefix_length: usize,
) ?usize {
    const name_start = prefix_length + @intFromBool(prefix_length != 0);
    for (messages) |*message| {
        const length = name_start + message.name.len;
        if (length > buffer.len) continue;
        if (prefix_length != 0) buffer[prefix_length] = '.';
        @memcpy(buffer[name_start..length], message.name);
        if (message == target) return length;
        if (findMessageScope(message.messages.items, target, buffer, length)) |found| return found;
    }
    return null;
}

pub fn lookupScope(file: *const schema.FileDescriptor, current: ?*const schema.MessageDescriptor, buffer: []u8) ?[]const u8 {
    if (current) |message| {
        if (messageScope(file, message, buffer)) |scope| return scope;
    }
    return if (file.package.len != 0) file.package else null;
}

pub fn extensionScope(file: *const schema.FileDescriptor, field: *const schema.FieldDescriptor) ?[]const u8 {
    if (field.full_name) |full_name| {
        const normalized = if (std.mem.startsWith(u8, full_name, ".")) full_name[1..] else full_name;
        if (std.mem.lastIndexOfScalar(u8, normalized, '.')) |idx| return normalized[0..idx];
        if (std.mem.startsWith(u8, full_name, ".")) return null;
    }
    return if (file.package.len != 0) file.package else null;
}

pub fn fieldLookupScope(file: *const schema.FileDescriptor, current: *const schema.MessageDescriptor, field: *const schema.FieldDescriptor, buffer: []u8) ?[]const u8 {
    if (field.extendee != null) return extensionScope(file, field);
    return lookupScope(file, current, buffer);
}
