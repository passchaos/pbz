#!/usr/bin/env python3
"""Exercise generateProtobuf as a downstream Zig package."""

import json
import os
from pathlib import Path
import subprocess
import sys
import tempfile


ROOT = Path(__file__).resolve().parents[1]
BUILD = """\
const std = @import("std");
const pbz = @import("pbz");

pub fn build(b: *std.Build) void {
    const target = b.standardTargetOptions(.{});
    const dep = b.dependency("pbz", .{ .target = target });
    const single = b.option(bool, "single-input", "Generate from one schema") orelse false;
    const generated = pbz.generateProtobuf(b, .{
        .dependency = dep,
        .proto_files = if (single) &.{"app.proto"} else &.{ "app.proto", "other.proto" },
        .include_dirs = &.{ b.path("preferred schemas"), b.path("shared schemas") },
        .output_suffix = ".ignored.zig",
        .parameter = "include_imports,runtime_import=runtime,strip_proto_ext=false,output_suffix=.wire.zig,descriptor=false",
    });
    const schema = generated.addModule(b, "app_schema", "app.proto", target, .Debug, dep.module("pbz"));
    const obj = b.addObject(.{
        .name = "consumer",
        .root_module = b.createModule(.{ .root_source_file = b.path("consumer.zig"), .target = target }),
    });
    obj.root_module.addImport("app_schema", schema);
    b.getInstallStep().dependOn(&obj.step);
    const output = b.addInstallFile(generated.generatedFile(b, "leaf.proto"), "leaf.zig");
    b.getInstallStep().dependOn(&output.step);
}
"""
CONSUMER = """\
const App = @import("app_schema").App;

export fn messageSize() usize {
    const message = App.init();
    return message.encodedSize();
}
"""


def write(directory, name, contents):
    (directory / name).write_text(contents, encoding="utf-8")


def check_build(zig, directory, field, *args):
    subprocess.run([zig, "build", "-j1", *args], cwd=directory, check=True)
    output = (directory / "zig-out" / "leaf.zig").read_text(encoding="utf-8")
    if f"pub const {field}_field" not in output:
        raise SystemExit(f"generation did not pick up the {field} schema field")
    if "pub const file_descriptor_proto" in output:
        raise SystemExit("descriptor=false still emitted an embedded descriptor")


def main():
    zig = sys.argv[1]
    cache = ROOT / ".zig-cache"
    cache.mkdir(exist_ok=True)
    with tempfile.TemporaryDirectory(prefix="pbz-build-", dir=cache) as temporary:
        project = Path(temporary)
        shared = project / "shared schemas"
        shared.mkdir()
        preferred = project / "preferred schemas"
        preferred.mkdir()
        dependency = json.dumps(os.path.relpath(ROOT, project).replace(os.sep, "/"), ensure_ascii=False)
        write(project, "build.zig.zon", f"""\
.{{ .name = .pbz_audit, .version = "0.0.0", .fingerprint = 0x659e4d9ee98920e6,
    .dependencies = .{{ .pbz = .{{ .path = {dependency} }} }}, .paths = .{{""}},
}}
""")
        write(project, "build.zig", BUILD)
        write(project, "consumer.zig", CONSUMER)
        write(project, "app.proto", 'syntax = "proto3"; import "mid.proto"; message App { Leaf value = 1; }\n')
        write(project, "mid.proto", 'syntax = "proto3"; import public "leaf.proto";\n')
        write(project, "other.proto", 'syntax = "proto3"; message Other {}\n')
        write(shared, "leaf.proto", 'syntax = "proto3"; message Leaf { int32 before_edit = 1; }\n')
        check_build(zig, project, "before_edit")
        write(shared, "leaf.proto", 'syntax = "proto3"; message Leaf { int32 after_edit = 1; }\n')
        check_build(zig, project, "after_edit")
        write(preferred, "leaf.proto", 'syntax = "proto3"; message Leaf { int32 preferred_source = 1; }\n')
        check_build(zig, project, "preferred_source")
        (preferred / "leaf.proto").unlink()
        check_build(zig, project, "after_edit")
        check_build(zig, project, "after_edit", "-Dsingle-input=true", "-Dtarget=riscv64-linux")
    print("pbz downstream codegen smoke test passed")


if __name__ == "__main__":
    main()
