const std = @import("std");
const parameters = @import("src/codegen/parameters.zig");

pub const GenerateProtobufOptions = struct {
    /// Optional dependency handle for consumers that already called
    /// `b.dependency("pbz", ...)`. If omitted, the helper resolves the pbz
    /// dependency from this build.zig type. When called inside pbz's own
    /// build.zig, pass `plugin_exe` instead.
    dependency: ?*std.Build.Dependency = null,
    /// Optional protoc-gen-pbz artifact. Useful inside this package's own
    /// build.zig or for advanced consumers that build the plugin themselves.
    plugin_exe: ?*std.Build.Step.Compile = null,
    /// `protoc` executable name/path.
    protoc: []const u8 = "protoc",
    /// .proto files to generate, relative to the caller build root.
    proto_files: []const []const u8,
    /// String include paths passed as `--proto_path=...`.
    include_paths: []const []const u8 = &.{},
    /// Lazy include directories passed as `--proto_path=...`.
    include_dirs: []const std.Build.LazyPath = &.{},
    /// Add the caller build root as a proto search path.
    include_build_root: bool = true,
    /// Raw protoc-gen-pbz parameter string. This is the same parameter surface
    /// as `protoc --pbz_opt=...` / `protoc-gen-pbz`. Explicit entries here
    /// override the corresponding typed defaults below.
    parameter: []const u8 = "",
    /// Directory basename inside zig-cache for generated files.
    output_dir_name: []const u8 = "pbz-generated",
    /// Default output suffix for the generator and generatedFile().
    output_suffix: []const u8 = ".pb.zig",
    /// Default suffix stripping behavior for the generator and generatedFile().
    strip_proto_ext: bool = true,
    /// Default import name for the generated code and addModule().
    pbz_import: []const u8 = "pbz",
};

pub const ProtobufCodegen = struct {
    run: *std.Build.Step.Run,
    step: *std.Build.Step,
    output_dir: std.Build.LazyPath,
    output_suffix: []const u8,
    strip_proto_ext: bool,
    pbz_import: []const u8,

    pub fn generatedFile(self: ProtobufCodegen, b: *std.Build, proto_file: []const u8) std.Build.LazyPath {
        const output_name = parameters.outputNameWithOptions(b.allocator, proto_file, self.output_suffix, self.strip_proto_ext) catch @panic("OOM");
        return self.output_dir.path(b, output_name);
    }

    pub fn addModule(
        self: ProtobufCodegen,
        b: *std.Build,
        name: []const u8,
        proto_file: []const u8,
        target: std.Build.ResolvedTarget,
        optimize: std.builtin.OptimizeMode,
        pbz_module: *std.Build.Module,
    ) *std.Build.Module {
        return b.addModule(name, .{
            .root_source_file = self.generatedFile(b, proto_file),
            .target = target,
            .optimize = optimize,
            .imports = &.{.{ .name = self.pbz_import, .module = pbz_module }},
        });
    }
};

/// Build-system codegen helper similar in spirit to prost-build.
///
/// The helper deliberately shells out to `protoc` with this package's
/// `protoc-gen-pbz` artifact, so it has the same descriptor handling and plugin
/// parameter support as the standalone executable. Consumers can depend on the
/// returned `step`, import generated files via `generatedFile()`, or create a
/// Zig module with `addModule()`.
pub fn generateProtobuf(b: *std.Build, options: GenerateProtobufOptions) ProtobufCodegen {
    const plugin = options.plugin_exe orelse if (options.dependency) |dep|
        dep.artifact("protoc-gen-pbz")
    else
        b.dependencyFromBuildZig(@This(), .{}).artifact("protoc-gen-pbz");

    const generator = parameters.parse(options.parameter, .{
        .output_suffix = options.output_suffix,
        .strip_proto_ext = options.strip_proto_ext,
        .pbz_import = options.pbz_import,
    }) catch @panic("invalid generateProtobuf parameter");
    if (!validParameterValue(generator.output_suffix) or !validParameterValue(generator.pbz_import))
        @panic("invalid generateProtobuf output_suffix or pbz_import");

    const sources = b.addWriteFiles();
    const driver = b.addExecutable(.{
        .name = "pbz-protoc-driver",
        .root_module = b.createModule(.{
            .root_source_file = sources.add("protoc_driver.zig", @embedFile("tools/protoc_driver.zig")),
            .target = b.graph.host,
            .optimize = .ReleaseFast,
        }),
    });
    const run = b.addRunArtifact(driver);
    run.setCwd(b.path("."));
    const snapshot = b.addRunArtifact(driver);
    snapshot.setCwd(b.path("."));
    snapshot.has_side_effects = true;
    snapshot.addArg("--snapshot");
    if (options.include_build_root) snapshot.addDirectoryArg(b.path("."));
    for (options.include_paths) |path| snapshot.addArg(path);
    for (options.include_dirs) |path| snapshot.addDirectoryArg(path);
    run.addFileInput(snapshot.captureStdOut(.{}));
    if (std.fs.path.isAbsolute(options.protoc)) {
        run.addFileArg(.{ .cwd_relative = options.protoc });
    } else if (std.mem.indexOfAny(u8, options.protoc, "/\\") != null) {
        run.addFileArg(b.path(options.protoc));
    } else if (b.findProgram(&.{options.protoc}, &.{})) |resolved| {
        run.addFileArg(.{ .cwd_relative = resolved });
    } else |_| {
        run.addArg(options.protoc);
    }
    _ = run.addDepFileOutputArg("pbz.d");
    run.addPrefixedArtifactArg("--plugin=protoc-gen-pbz=", plugin);
    if (options.include_build_root) run.addArg("--proto_path=.");
    for (options.include_paths) |path| run.addArg(b.fmt("--proto_path={s}", .{path}));
    for (options.include_dirs) |dir| run.addPrefixedDirectoryArg("--proto_path=", dir);
    run.addArg(b.fmt(
        "--pbz_opt=include_imports={},generated_info={},pbz_import={s},json={},text={},descriptor={},output_suffix={s},strip_proto_ext={}",
        .{ generator.include_imports, generator.generated_info, generator.pbz_import, generator.emit_json, generator.emit_text, generator.emit_descriptor, generator.output_suffix, generator.strip_proto_ext },
    ));
    const output_dir = run.addPrefixedOutputDirectoryArg("--pbz_out=", options.output_dir_name);
    run.addArg("--");
    for (options.proto_files) |proto_file| {
        run.addFileInput(b.path(proto_file));
        run.addArg(proto_file);
    }
    return .{
        .run = run,
        .step = &run.step,
        .output_dir = output_dir,
        .output_suffix = b.dupe(generator.output_suffix),
        .strip_proto_ext = generator.strip_proto_ext,
        .pbz_import = b.dupe(generator.pbz_import),
    };
}

fn validParameterValue(value: []const u8) bool {
    return value.len != 0 and std.mem.indexOfScalar(u8, value, ',') == null and
        std.mem.trim(u8, value, " \t\r\n").len == value.len;
}

pub fn build(b: *std.Build) void {
    const target = b.standardTargetOptions(.{});
    const optimize = b.standardOptimizeOption(.{});
    const python = b.findProgram(&.{ "python3", "python" }, &.{}) catch "python3";

    const mod = b.addModule("pbz", .{
        .root_source_file = b.path("src/root.zig"),
        .target = target,
        .optimize = optimize,
    });

    const lib = b.addLibrary(.{
        .linkage = .static,
        .name = "pbz",
        .root_module = mod,
    });
    b.installArtifact(lib);

    const host_mod = if (target.query.isNative()) mod else b.createModule(.{
        .root_source_file = b.path("src/root.zig"),
        .target = b.graph.host,
        .optimize = optimize,
    });
    const plugin_exe = b.addExecutable(.{
        .name = "protoc-gen-pbz",
        .root_module = b.createModule(.{
            .root_source_file = b.path("src/protoc_gen_pbz.zig"),
            .target = b.graph.host,
            .optimize = optimize,
            .imports = &.{.{ .name = "pbz", .module = host_mod }},
        }),
    });
    b.installArtifact(plugin_exe);

    const conformance_exe = b.addExecutable(.{
        .name = "pbz-conformance",
        .root_module = b.createModule(.{
            .root_source_file = b.path("src/pbz_conformance.zig"),
            .target = target,
            .optimize = optimize,
            .imports = &.{.{ .name = "pbz", .module = mod }},
        }),
    });
    b.installArtifact(conformance_exe);

    // Generated-code conformance runner. The test message modules are generated
    // from the conformance source cache, so this is a separate step instead of
    // part of the default install/check graph.
    const conformance_generated_run = b.addSystemCommand(&.{
        "sh",
        b.pathFromRoot("tools/generate_conformance_messages.sh"),
    });
    conformance_generated_run.addArtifactArg(plugin_exe);
    const conformance_generated_dir = conformance_generated_run.addOutputDirectoryArg("conformance-generated");
    const conformance_generated_module = b.createModule(.{
        .root_source_file = conformance_generated_dir.path(b, "root.zig"),
        .target = target,
        .optimize = optimize,
        .imports = &.{.{ .name = "pbz", .module = mod }},
    });
    const conformance_generated_exe = b.addExecutable(.{
        .name = "pbz-conformance-generated",
        .root_module = b.createModule(.{
            .root_source_file = b.path("src/pbz_conformance_generated.zig"),
            .target = target,
            .optimize = optimize,
            .imports = &.{
                .{ .name = "pbz", .module = mod },
                .{ .name = "conformance_generated", .module = conformance_generated_module },
            },
        }),
    });
    const install_conformance_generated = b.addInstallArtifact(conformance_generated_exe, .{});
    const conformance_generated_step = b.step("conformance-generated", "Build the generated-code conformance runner");
    conformance_generated_step.dependOn(&install_conformance_generated.step);

    const cli_exe = b.addExecutable(.{
        .name = "pbz",
        .root_module = b.createModule(.{
            .root_source_file = b.path("src/pbz_cli.zig"),
            .target = target,
            .optimize = optimize,
            .imports = &.{.{ .name = "pbz", .module = mod }},
        }),
    });
    b.installArtifact(cli_exe);

    const fuzz_exe = b.addExecutable(.{
        .name = "pbz-fuzz",
        .root_module = b.createModule(.{
            .root_source_file = b.path("src/pbz_fuzz.zig"),
            .target = target,
            .optimize = optimize,
            .imports = &.{
                .{ .name = "pbz", .module = mod },
                .{ .name = "person_pb", .module = b.createModule(.{
                    .root_source_file = b.path("examples/generated/person.pb.zig"),
                    .target = target,
                    .optimize = optimize,
                    .imports = &.{.{ .name = "pbz", .module = mod }},
                }) },
            },
        }),
    });
    const run_fuzz = b.addRunArtifact(fuzz_exe);
    if (b.option(usize, "fuzz-iterations", "Number of standalone fuzz iterations")) |iterations| {
        run_fuzz.addArg("--iterations");
        run_fuzz.addArg(b.fmt("{d}", .{iterations}));
    }
    if (b.option(u64, "fuzz-seed", "Standalone fuzz PRNG seed")) |seed| {
        run_fuzz.addArg("--seed");
        run_fuzz.addArg(b.fmt("{d}", .{seed}));
    }
    const fuzz_step = b.step("fuzz", "Run the standalone fuzzer");
    fuzz_step.dependOn(&run_fuzz.step);

    const run_fuzz_smoke = b.addRunArtifact(fuzz_exe);
    run_fuzz_smoke.addArgs(&.{ "--iterations", "20000", "--seed", "0" });
    const fuzz_smoke_step = b.step("fuzz-smoke", "Run a short deterministic standalone fuzz pass");
    fuzz_smoke_step.dependOn(&run_fuzz_smoke.step);

    const tests = b.addTest(.{
        .root_module = mod,
    });
    const run_tests = b.addRunArtifact(tests);

    const examples_step = b.step("examples", "Build and run examples");
    const example_names = [_][]const u8{
        "wire",
        "dynamic_message",
        "json_text",
        "dynamic_json_options",
        "dynamic_text_options",
        "registry_loader",
        "dynamic_groups",
        "dynamic_editions_features",
        "dynamic_defaults",
        "dynamic_enum_alias",
        "dynamic_public_imports",
        "dynamic_weak_imports",
        "dynamic_reserved_text",
        "dynamic_messageset",
        "descriptors_codegen",
        "reflection_facade",
        "generated_types",
        "generated_performance",
        "generated_advanced",
        "generated_required",
        "generated_defaults",
        "generated_extensions",
        "generated_identifiers",
        "generated_enum_alias",
        "generated_json_names",
        "generated_messageset",
        "generated_map_keys",
        "generated_nested_types",
        "generated_unpacked",
        "generated_public_imports",
        "generated_proto3_optional",
        "generated_merge_semantics",
        "generated_clone_owned",
        "generated_unknown_mutation",
        "generated_closed_enum",
        "generated_imports",
        "generated_groups",
        "generated_recursive",
        "generated_streaming",
        "ownership_patterns",
        "well_known_types",
        "any_dynamic",
        "any_type_url",
        "proto2_extensions",
        "conformance",
    };
    for (example_names) |example_name| {
        const root_source_file = b.fmt("examples/{s}.zig", .{example_name});
        const example_exe = b.addExecutable(.{
            .name = b.fmt("pbz-example-{s}", .{example_name}),
            .root_module = b.createModule(.{
                .root_source_file = b.path(root_source_file),
                .target = target,
                .optimize = optimize,
                .imports = &.{.{ .name = "pbz", .module = mod }},
            }),
        });
        const run_example = b.addRunArtifact(example_exe);
        examples_step.dependOn(&run_example.step);
    }

    const build_codegen = generateProtobuf(b, .{
        .plugin_exe = plugin_exe,
        .proto_files = &.{"examples/proto/person.proto"},
        .include_paths = &.{"examples/proto"},
        .output_dir_name = "pbz-build-codegen-smoke",
    });
    const build_codegen_module = build_codegen.addModule(
        b,
        "build_codegen_person_pb",
        "examples/proto/person.proto",
        target,
        optimize,
        mod,
    );
    const build_codegen_smoke_exe = b.addExecutable(.{
        .name = "pbz-example-build-codegen",
        .root_module = b.createModule(.{
            .root_source_file = b.path("examples/build_codegen.zig"),
            .target = target,
            .optimize = optimize,
            .imports = &.{
                .{ .name = "pbz", .module = mod },
                .{ .name = "person_pb", .module = build_codegen_module },
            },
        }),
    });
    build_codegen_smoke_exe.step.dependOn(build_codegen.step);
    const run_build_codegen_smoke = b.addRunArtifact(build_codegen_smoke_exe);
    const build_codegen_step = b.step("build-codegen-smoke", "Generate protobuf code during build.zig and run smoke test");
    build_codegen_step.dependOn(&run_build_codegen_smoke.step);
    const build_codegen_downstream = b.addSystemCommand(&.{ python, "tools/smoke_build_codegen.py", b.graph.zig_exe });
    build_codegen_step.dependOn(&build_codegen_downstream.step);
    examples_step.dependOn(&run_build_codegen_smoke.step);

    const bench_exe = b.addExecutable(.{
        .name = "pbz-bench",
        .root_module = b.createModule(.{
            .root_source_file = b.path("bench/pbz_bench.zig"),
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .imports = &.{
                .{ .name = "pbz", .module = mod },
                .{ .name = "person_pb", .module = b.createModule(.{
                    .root_source_file = b.path("examples/generated/person.pb.zig"),
                    .target = target,
                    .optimize = optimize,
                    .imports = &.{.{ .name = "pbz", .module = mod }},
                }) },
            },
        }),
    });
    const run_bench = b.addRunArtifact(bench_exe);
    const bench_step = b.step("bench", "Run pbz benchmark baseline");
    bench_step.dependOn(&run_bench.step);

    // Temporary focused JSON parse probe for fast iteration.
    const json_probe_exe = b.addExecutable(.{
        .name = "json-probe",
        .root_module = b.createModule(.{
            .root_source_file = b.path("bench/json_probe.zig"),
            .target = target,
            .optimize = optimize,
            .link_libc = true,
            .imports = &.{
                .{ .name = "pbz", .module = mod },
                .{ .name = "person_pb", .module = b.createModule(.{
                    .root_source_file = b.path("examples/generated/person.pb.zig"),
                    .target = target,
                    .optimize = optimize,
                    .imports = &.{.{ .name = "pbz", .module = mod }},
                }) },
            },
        }),
    });
    const run_json_probe = b.addRunArtifact(json_probe_exe);
    const json_probe_step = b.step("json-probe", "Run focused JSON parse probe");
    json_probe_step.dependOn(&run_json_probe.step);
    const scale_mod = b.createModule(.{
        .root_source_file = b.path("src/root.zig"),
        .target = b.graph.host,
        .optimize = .ReleaseFast,
    });
    const scale_probe = b.addExecutable(.{
        .name = "pbz-scale-probe",
        .root_module = b.createModule(.{
            .root_source_file = b.path("bench/scale_probe.zig"),
            .target = b.graph.host,
            .optimize = .ReleaseFast,
            .link_libc = true,
            .imports = &.{.{ .name = "pbz", .module = scale_mod }},
        }),
    });
    const scale_probe_step = b.step("scale-probe", "Measure format graph setup and wide dynamic decoding");
    const run_scale_probe = b.addRunArtifact(scale_probe);
    scale_probe_step.dependOn(&run_scale_probe.step);

    const run_summary_self_test = b.addSystemCommand(&.{
        python,
        "bench/summarize_compare.py",
        "--self-test",
    });
    const run_generated_examples_check = b.addSystemCommand(&.{
        python,
        "tools/check_generated_examples.py",
        "--plugin",
    });
    run_generated_examples_check.addArtifactArg(plugin_exe);
    const generated_examples_check_step = b.step("check-generated-examples", "Regenerate checked-in protobuf examples and verify no drift");
    generated_examples_check_step.dependOn(&run_generated_examples_check.step);
    const generated_contracts = b.addSystemCommand(&.{ python, "tools/smoke_generated_contracts.py", "--zig", b.graph.zig_exe, "--plugin" });
    generated_contracts.addArtifactArg(plugin_exe);
    const generated_contracts_step = b.step("generated-contracts-smoke", "Verify generated format contracts");
    generated_contracts_step.dependOn(&generated_contracts.step);
    const validation_smoke = b.addSystemCommand(&.{ python, "tools/smoke_validation.py" });
    const validation_smoke_step = b.step("validation-smoke", "Verify validation scripts reject incomplete runs");
    validation_smoke_step.dependOn(&validation_smoke.step);
    const run_conformance_smoke = b.addSystemCommand(&.{
        python,
        "tools/smoke_conformance.py",
        "--exe",
    });
    run_conformance_smoke.addArtifactArg(conformance_exe);
    const conformance_smoke_step = b.step("conformance-smoke", "Run lightweight pbz-conformance smoke test");
    conformance_smoke_step.dependOn(&run_conformance_smoke.step);

    const run_cli_smoke = b.addSystemCommand(&.{
        python,
        "tools/smoke_cli.py",
        "--exe",
    });
    run_cli_smoke.addArtifactArg(cli_exe);
    const cli_smoke_step = b.step("cli-smoke", "Run lightweight pbz CLI smoke test");
    cli_smoke_step.dependOn(&run_cli_smoke.step);

    const test_step = b.step("test", "Run library tests");
    test_step.dependOn(&run_tests.step);
    test_step.dependOn(examples_step);
    test_step.dependOn(&run_summary_self_test.step);

    const fmt_check = b.addSystemCommand(&.{ b.graph.zig_exe, "fmt", "--check", "build.zig", "src", "bench", "tools" });
    fmt_check.setCwd(b.path("."));
    for (example_names) |example_name| {
        fmt_check.addArg(b.fmt("examples/{s}.zig", .{example_name}));
    }
    const fmt_check_step = b.step("fmt-check", "Verify hand-written sources are zig fmt clean");
    fmt_check_step.dependOn(&fmt_check.step);

    const check_step = b.step("check", "Run non-benchmark validation gates");
    check_step.dependOn(test_step);
    check_step.dependOn(build_codegen_step);
    check_step.dependOn(generated_examples_check_step);
    check_step.dependOn(generated_contracts_step);
    check_step.dependOn(validation_smoke_step);
    check_step.dependOn(conformance_smoke_step);
    check_step.dependOn(cli_smoke_step);
    check_step.dependOn(fuzz_smoke_step);
    check_step.dependOn(fmt_check_step);
}
