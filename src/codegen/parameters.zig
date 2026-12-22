const std = @import("std");

pub const Options = struct {
    include_imports: bool = false,
    generated_info: bool = true,
    pbz_import: []const u8 = "pbz",
    emit_json: bool = true,
    emit_text: bool = true,
    emit_descriptor: bool = true,
    output_suffix: []const u8 = ".pb.zig",
    strip_proto_ext: bool = true,
};

pub fn parse(parameter: []const u8, defaults: Options) error{InvalidPluginParameter}!Options {
    var options = defaults;
    var parts = std.mem.splitScalar(u8, parameter, ',');
    while (parts.next()) |raw_part| {
        const part = std.mem.trim(u8, raw_part, " \t\r\n");
        if (part.len == 0) continue;
        const key, const maybe_value = splitParameter(part);
        if (std.mem.eql(u8, key, "include_imports") or std.mem.eql(u8, key, "emit_imports")) {
            options.include_imports = try parseParameterBool(maybe_value orelse "true");
        } else if (std.mem.eql(u8, key, "generated_info") or std.mem.eql(u8, key, "annotate_code")) {
            options.generated_info = try parseParameterBool(maybe_value orelse "true");
        } else if (std.mem.eql(u8, key, "pbz_import") or std.mem.eql(u8, key, "runtime_import")) {
            options.pbz_import = maybe_value orelse return error.InvalidPluginParameter;
            if (options.pbz_import.len == 0) return error.InvalidPluginParameter;
        } else if (std.mem.eql(u8, key, "json") or std.mem.eql(u8, key, "emit_json")) {
            options.emit_json = try parseParameterBool(maybe_value orelse "true");
        } else if (std.mem.eql(u8, key, "text") or std.mem.eql(u8, key, "text_format") or std.mem.eql(u8, key, "emit_text")) {
            options.emit_text = try parseParameterBool(maybe_value orelse "true");
        } else if (std.mem.eql(u8, key, "descriptor") or std.mem.eql(u8, key, "emit_descriptor")) {
            options.emit_descriptor = try parseParameterBool(maybe_value orelse "true");
        } else if (std.mem.eql(u8, key, "output_suffix")) {
            options.output_suffix = maybe_value orelse return error.InvalidPluginParameter;
            if (options.output_suffix.len == 0) return error.InvalidPluginParameter;
        } else if (std.mem.eql(u8, key, "strip_proto_ext")) {
            options.strip_proto_ext = try parseParameterBool(maybe_value orelse "true");
        } else if (std.mem.eql(u8, key, "paths")) {
            const value = maybe_value orelse return error.InvalidPluginParameter;
            if (!std.mem.eql(u8, value, "source_relative")) return error.InvalidPluginParameter;
        } else {
            return error.InvalidPluginParameter;
        }
    }
    return options;
}

fn splitParameter(part: []const u8) struct { []const u8, ?[]const u8 } {
    if (std.mem.indexOfScalar(u8, part, '=')) |idx| {
        return .{ std.mem.trim(u8, part[0..idx], " \t\r\n"), std.mem.trim(u8, part[idx + 1 ..], " \t\r\n") };
    }
    return .{ part, null };
}

fn parseParameterBool(value: []const u8) error{InvalidPluginParameter}!bool {
    if (std.ascii.eqlIgnoreCase(value, "true") or std.mem.eql(u8, value, "1")) return true;
    if (std.ascii.eqlIgnoreCase(value, "false") or std.mem.eql(u8, value, "0")) return false;
    return error.InvalidPluginParameter;
}

pub fn outputNameWithOptions(allocator: std.mem.Allocator, input: []const u8, suffix: []const u8, strip_proto_ext: bool) std.mem.Allocator.Error![]u8 {
    const base = if (input.len == 0) "schema.proto" else input;
    const stem = if (strip_proto_ext and std.mem.endsWith(u8, base, ".proto")) base[0 .. base.len - 6] else base;
    return try std.fmt.allocPrint(allocator, "{s}{s}", .{ stem, suffix });
}
