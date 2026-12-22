const std = @import("std");

pub fn main(init: std.process.Init) !void {
    const allocator = init.arena.allocator();
    const io = init.io;
    const args = try init.minimal.args.toSlice(allocator);
    if (args.len >= 2 and std.mem.eql(u8, args[1], "--snapshot"))
        return writeSearchSnapshot(allocator, io, args[2..]);
    if (args.len < 6) return error.InvalidArguments;
    const protoc = args[1];
    const depfile = args[2];
    const options_end = for (args[3..], 3..) |arg, index| {
        if (std.mem.eql(u8, arg, "--")) break index;
    } else return error.InvalidArguments;
    const options = args[3..options_end];
    const inputs = args[options_end + 1 ..];
    if (inputs.len == 0) return error.InvalidArguments;

    const dir = std.Io.Dir.cwd();
    const cwd = try std.process.currentPathAlloc(io, allocator);
    const raw_depfile = try std.fmt.allocPrint(allocator, "{s}.raw", .{depfile});
    const dependency_arg = try std.fmt.allocPrint(allocator, "--dependency_out={s}", .{raw_depfile});
    defer dir.deleteFile(io, raw_depfile) catch {};

    var deps = std.StringHashMap(void).init(allocator);
    var command: std.ArrayList([]const u8) = .empty;
    try command.append(allocator, protoc);
    try command.appendSlice(allocator, options);
    if (inputs.len == 1) try command.append(allocator, dependency_arg);
    try command.appendSlice(allocator, inputs);
    try runProtoc(io, command.items);

    if (inputs.len == 1) {
        try collectDependencies(io, allocator, cwd, raw_depfile, &deps);
    } else {
        // protoc emits dependencies for only one input. Generate the entire
        // request once, then ask protoc for the dependency paths per input.
        const scratch = try std.fmt.allocPrint(allocator, "{s}.desc", .{depfile});
        defer dir.deleteFile(io, scratch) catch {};
        command.clearRetainingCapacity();
        try command.append(allocator, protoc);
        for (options) |arg| {
            if (std.mem.startsWith(u8, arg, "--proto_path=")) try command.append(allocator, arg);
        }
        try command.append(allocator, try std.fmt.allocPrint(allocator, "--descriptor_set_out={s}", .{scratch}));
        try command.append(allocator, dependency_arg);
        try command.append(allocator, "");
        for (inputs) |input| {
            command.items[command.items.len - 1] = input;
            try runProtoc(io, command.items);
            try collectDependencies(io, allocator, cwd, raw_depfile, &deps);
        }
    }

    var out: std.Io.Writer.Allocating = .init(allocator);
    try out.writer.writeAll("pbz:");
    var paths = deps.keyIterator();
    while (paths.next()) |path| try out.writer.print(" \"{s}\"", .{path.*});
    try out.writer.writeByte('\n');
    try dir.writeFile(io, .{ .sub_path = depfile, .data = out.written() });
}

fn writeSearchSnapshot(allocator: std.mem.Allocator, io: std.Io, directories: []const []const u8) !void {
    var names: std.ArrayList([]const u8) = .empty;
    for (directories, 0..) |path, index| {
        var dir = std.Io.Dir.cwd().openDir(io, path, .{ .iterate = true }) catch |err| switch (err) {
            error.FileNotFound => continue,
            else => return err,
        };
        defer dir.close(io);
        var walk = try dir.walk(allocator);
        defer walk.deinit();
        while (try walk.next(io)) |entry| {
            if (entry.kind == .directory and (std.mem.eql(u8, entry.basename, ".git") or
                std.mem.eql(u8, entry.basename, ".zig-cache") or std.mem.eql(u8, entry.basename, "zig-out")))
            {
                walk.leave(io);
                continue;
            }
            if (std.mem.endsWith(u8, entry.path, ".proto"))
                try names.append(allocator, try std.fmt.allocPrint(allocator, "{d}:{s}\n", .{ index, entry.path }));
        }
    }
    std.mem.sort([]const u8, names.items, {}, struct {
        fn lessThan(_: void, a: []const u8, b: []const u8) bool {
            return std.mem.order(u8, a, b) == .lt;
        }
    }.lessThan);
    var buffer: [4096]u8 = undefined;
    var out = std.Io.File.stdout().writerStreaming(io, &buffer);
    for (names.items) |name| try out.interface.writeAll(name);
    try out.interface.flush();
}

fn runProtoc(io: std.Io, argv: []const []const u8) !void {
    var child = try std.process.spawn(io, .{ .argv = argv, .stdin = .ignore });
    return switch (try child.wait(io)) {
        .exited => |code| if (code == 0) {} else error.ProtocFailed,
        else => error.ProtocFailed,
    };
}

fn collectDependencies(
    io: std.Io,
    allocator: std.mem.Allocator,
    cwd: []const u8,
    raw_depfile: []const u8,
    deps: *std.StringHashMap(void),
) !void {
    const bytes = try std.Io.Dir.cwd().readFileAlloc(io, raw_depfile, allocator, .limited(64 * 1024 * 1024));
    const start = std.mem.indexOf(u8, bytes, ": ") orelse return error.InvalidDependencyFile;
    // protoc prints one unescaped pathname per line. Quote the entire path
    // for Zig's makefile parser so spaces in include directories are retained.
    var paths = std.mem.splitScalar(u8, bytes[start + 1 ..], '\n');
    while (paths.next()) |line| {
        const entry = std.mem.trimEnd(u8, line, "\r");
        if (entry.len == 0) continue;
        if (entry[0] != ' ') return error.InvalidDependencyFile;
        const path = if (entry[entry.len - 1] == '\\') entry[1 .. entry.len - 1] else entry[1..];
        if (path.len == 0 or std.mem.indexOfScalar(u8, path, '"') != null) return error.InvalidDependencyFile;
        const absolute = try std.fs.path.resolve(allocator, &.{ cwd, path });
        try deps.put(absolute, {});
    }
}
