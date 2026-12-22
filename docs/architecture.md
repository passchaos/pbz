# pbz architecture

`pbz` is a pure Zig Protocol Buffers toolkit. It has two message runtimes that
share one schema model:

- **dynamic** messages driven by descriptors at runtime (reflection, CLI,
  conformance, tooling);
- **generated** Zig structs emitted by `protoc-gen-pbz` (hot paths,
  C++/Rust-style concrete types).

Both runtimes expose the same wire, JSON, and TextFormat semantics.

## Layering

Dependencies point downward; no module imports a higher layer.

| Layer | Modules | Responsibility |
|---|---|---|
| Wire primitives | `src/wire.zig` | varint/fixed/group readers and writers, tags, raw unknown-field storage |
| Schema model | `src/schema.zig` | `FileDescriptor`, `MessageDescriptor`, `FieldDescriptor`, enums, oneofs, services, options, features |
| Source parser | `src/parser.zig` | `.proto` lexer/parser for proto2, proto3, and editions, including option and feature syntax |
| Descriptor codec | `src/descriptor.zig` | `descriptor.proto` encode/decode, `FileDescriptorSet`, `FeatureSetDefaults`, `GeneratedCodeInfo` |
| Registry / loader | `src/registry.zig`, `src/registry/{scope,name,index}.zig`, `src/loader.zig` | shared scope lookup, prepared symbol indexes, batch registration and strict option validation |
| Dynamic runtime | `src/dynamic.zig` | descriptor-driven message storage, encode/decode, unknown fields, merge/reuse |
| Format frontends | `src/json.zig`, `src/json_value.zig`, `src/text.zig`, `src/wkt.zig` | JSON/TextFormat parse/stringify, lean JSON value tree for generated parsers, canonical well-known-type forms |
| Generated format metadata | `src/format.zig` | reusable Registry over generated descriptors and their imports |
| Reflection | `src/reflect.zig`, `src/reflect/{file,descriptor,helpers}.zig` | message operations and facade over file and descriptor metadata |
| Code generation | `src/codegen.zig`, `src/codegen/*.zig`, `src/plugin.zig` | `protoc` plugin protocol, Zig emission (declarations, binary, JSON, TextFormat), generated descriptors and dynamic bridges |
| Entry points | `src/pbz_cli.zig`, `src/protoc_gen_pbz.zig`, `src/pbz_fuzz.zig`, `src/pbz_conformance*.zig` | CLI, plugin executable, fuzzer, conformance subprocesses |
| Public facade | `src/root.zig` | re-exports the stable public API surface |

## Data flows

- **Source to schema**: `ProtoParser.parse` → `schema.FileDescriptor`.
  `Registry.addFile` resolves imports and symbols; `loader.loadDir` /
  `loadMemory` walk source trees and build a registry.
- **Source to generated code**: `protoc` invokes `protoc-gen-pbz` with a
  `CodeGeneratorRequest` (`src/plugin.zig`); `src/codegen.zig` emits one
  `<name>.pb.zig` per file, embedding the serialized `FileDescriptorProto`.
  `generateProtobuf` calls the host build of the same plugin and feeds
  `protoc`'s transitive dependencies into Zig's build cache.
- **Binary runtime**: generated structs encode/decode directly against
  `pbz.wire`; dynamic messages walk descriptors and reuse the same wire
  primitives.
- **JSON/TextFormat**: the dynamic path parses into `pbz.json.Value` /
  `dynamic.DynamicMessage`; generated code parses with a lean value tree
  (`src/json_value.zig`) and emits field code specialized per message. Complex
  constructs fall back to the registry-aware dynamic parser
  (`jsonParseConformant` / `parseTextConformant`).
- **Descriptors at runtime**: a generated format context holds the decoded
  descriptor graph and Registry for conformant parsing and `Any` JSON. The
  format bridge encodes with that Registry before decoding an owned generated
  message.
- **Enum validation**: the source parser and descriptor decoder share
  `src/schema/enum_validation.zig`, which indexes declared names and numbers
  and computes each enum value's canonical spelling once.

## Design principles

1. **Conformance first.** Behavior follows protobuf 36.2 semantics; the upstream
   conformance suite (binary/JSON/TextFormat) is the primary gate. See
   `bench/COVERAGE.md` for the current evidence.
2. **Two runtimes, one model.** Dynamic and generated paths share descriptors,
   wire rules, WKT forms, and option semantics, so fixes land in both.
3. **Zero-copy where it is sound, owning where it is not.** Borrowed views and
   slices are public APIs for scatter/gather use; `decodeOwned`/`adoptOwned`
   provide arena-backed owning values. Benchmarks report both modes; the fair
   mode (`--exclude-zero-copy`) compares owning/contiguous paths only. See
   `docs/ownership.md`.
4. **Performance from public APIs.** Benchmark wins come from documented
   generated/runtime entry points (`encodeIntoAssumeCapacity`,
   `writeToAssumeCapacity`, `decodeKnownReuse`, field views/slices, packed
   iterators), not benchmark-only code.
5. **Pure Zig, explicit allocators.** No C dependencies at runtime; every
   allocation goes through a caller-provided `std.mem.Allocator`.
6. **Generated output is checked in and drift-checked.**
   `zig build check-generated-examples` regenerates `examples/generated/*` and
   fails on any difference.

## Module size map

Implementation sizes exclude `test` blocks. Files above roughly 2k lines are
candidates for further splitting; the current intentional structure is:

| File | Implementation lines | Role |
|---|---:|---|
| `src/codegen.zig` | ~1.8k | codegen hub: orchestration, normalization, shared emit helpers; phase modules under `src/codegen/` |
| `src/reflect.zig` | ~2.1k | reflection facade and message operations; metadata in `src/reflect/{file,descriptor}.zig` |
| `src/descriptor.zig` | ~3.7k | descriptor codec |
| `src/parser.zig` | ~3.0k | `.proto` parser |
| `src/dynamic.zig` | ~2.4k | dynamic runtime |
| `src/schema.zig` | ~2.2k | schema model |
| `src/wire.zig` | ~2.1k | wire primitives |
| `src/wkt.zig` | ~2.0k | well-known types |
| `src/json.zig` | ~1.7k | dynamic JSON |
| `src/registry.zig` | ~1.7k | registry |
| `src/text.zig` | ~1.4k | dynamic TextFormat |

Tests for `descriptor`, `dynamic`, `parser`, `json`, `wire`, and `registry` live
in sibling `<module>_tests.zig` files. Each module ends with
`test { _ = @import("<module>_tests.zig"); }`, so `zig build test` discovers
them while library builds ignore the import. Private declarations that the
tests need are grouped under a `test_helpers` namespace in the module.

## Validation map

| Command | Scope |
|---|---|
| `zig build check` | unit tests, examples, downstream codegen, generated format contracts, validation fault injection, drift, fmt, CLI, conformance and fuzz smoke |
| `zig build test` | unit tests + examples + summarizer self-test |
| `zig build fmt-check` | `zig fmt --check` over hand-written sources |
| `zig build check-generated-examples` | regenerate checked-in examples, fail on drift |
| `tools/run_conformance.sh` | full upstream conformance (dynamic or generated mode) |
| `zig build validation-smoke` | inject process failures and incomplete results into POSIX validation scripts |
| `zig build generated-contracts-smoke` | generated schema identity, TextFormat boundaries and canonical WKT JSON |
| `zig build scale-probe` | descriptor graph preparation and wide dynamic decoding performance |
| `tools/run_corpus_differential.sh` | `.proto` parsing and descriptor round-trip parity against protoc |
| `bench/run_compare.sh` + `bench/summarize_compare.py` | cross-language performance matrix |
