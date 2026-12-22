const std = @import("std");
const pbz = @import("pbz");

const allocator = std.heap.c_allocator;

fn ns(io: std.Io) u64 {
    return @intCast(std.Io.Clock.awake.now(io).nanoseconds);
}

fn makeFile(gpa: std.mem.Allocator, name: []const u8, source: []const u8, imports: []const ?*const pbz.format.GeneratedFile) !*const pbz.format.GeneratedFile {
    var file = try pbz.ProtoParser.parse(gpa, source);
    const node = try gpa.create(pbz.format.GeneratedFile);
    node.* = .{ .name = name, .descriptor_proto = try pbz.encodeFileDescriptorProto(gpa, &file, name), .imports = imports };
    file.deinit();
    return node;
}

fn benchmarkGraph(io: std.Io) !void {
    for ([_]usize{ 32, 64, 128, 256 }) |count| {
        var fixture = std.heap.ArenaAllocator.init(allocator);
        defer fixture.deinit();
        const gpa = fixture.allocator();
        const imports = try gpa.alloc(?*const pbz.format.GeneratedFile, count);
        var source = std.Io.Writer.Allocating.init(gpa);
        try source.writer.writeAll("syntax = \"proto3\"; package probe;\n");
        var bytes: usize = 0;
        for (imports, 0..) |*import, i| {
            const name = try std.fmt.allocPrint(gpa, "leaf{d}.proto", .{i});
            const proto = try std.fmt.allocPrint(gpa, "syntax = \"proto3\"; package p{d}; message Leaf {{ int32 id = 1; }}", .{i});
            import.* = try makeFile(gpa, name, proto, &.{});
            bytes += import.*.?.descriptor_proto.len;
            try source.writer.print("import \"{s}\";\n", .{name});
        }
        const root = try makeFile(gpa, "root.proto", source.written(), imports);
        bytes += root.descriptor_proto.len;
        var timings: [7]u64 = undefined;
        var retained: usize = 0;
        for (&timings) |*elapsed| {
            var ctx = pbz.format.Context.init(allocator, root);
            const start = ns(io);
            try ctx.prepare();
            elapsed.* = ns(io) - start;
            if (ctx.registry.files.items.len != count + 1) return error.InvalidFixture;
            retained = ctx.arena.?.queryCapacity();
            ctx.deinit();
        }
        std.mem.sort(u64, &timings, {}, std.sort.asc(u64));
        std.debug.print("\nimports={d}, descriptor bytes={d}, retained arena capacity={d}, median prepare time={d} us", .{ count, bytes, retained, timings[3] / 1000 });
    }
    std.debug.print("\n", .{});
}

fn benchmarkDecode(io: std.Io) !void {
    for ([_]usize{ 128, 256, 512, 1024 }) |count| {
        var source = std.Io.Writer.Allocating.init(allocator);
        defer source.deinit();
        try source.writer.writeAll("syntax = \"proto3\";\nmessage Wide {\n");
        var wire = pbz.Writer.init(allocator);
        defer wire.deinit();
        for (1..count + 1) |i| {
            try source.writer.print("int32 f{d} = {d};\n", .{ i, i });
            try wire.writeInt32(@intCast(i), 7);
        }
        try source.writer.writeAll("}\n");
        var file = try pbz.ProtoParser.parse(allocator, source.written());
        defer file.deinit();
        var msg = pbz.DynamicMessage.init(allocator, file.findMessage("Wide").?);
        defer msg.deinit();
        for (0..10) |_| try msg.decode(&file, wire.slice());
        if (msg.fields.items.len != count) return error.InvalidFixture;
        if (msg.getByNumber(@intCast(count)).?.values.items[0].int32 != 7) return error.InvalidFixture;
        var timings: [7]u64 = undefined;
        for (&timings) |*elapsed| {
            const start = ns(io);
            for (0..100) |_| {
                try msg.decode(&file, wire.slice());
                std.mem.doNotOptimizeAway(&msg);
            }
            elapsed.* = (ns(io) - start) / 100;
        }
        std.mem.sort(u64, &timings, {}, std.sort.asc(u64));
        std.debug.print("\nfields={d}, wire bytes={d}, median decode={d} ns/op", .{ count, wire.slice().len, timings[3] });
    }
    std.debug.print("\n", .{});
}

pub fn main(init: std.process.Init) !void {
    try benchmarkGraph(init.io);
    try benchmarkDecode(init.io);
}
