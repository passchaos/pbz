# pbz code generation

`protoc-gen-pbz` converts `.proto` files into plain Zig structs. The same
generator is available through `build.zig`'s `generateProtobuf` helper. This
document covers the output layout, generator parameters, and the generated API
surface.

## Output layout

For `package demo; message Person { ... }` in `person.proto`, the generated
`person.pb.zig` contains:

- `pub const demo = struct { ... }` — a namespace mirroring the protobuf
  package; nested messages/enums become nested Zig declarations.
- `pub const Person = struct { ... }` — a plain Zig struct with public fields
  (no getters/setters).
- Message and enum descriptor lookup helpers (`Person.descriptor(file)`).
- An embedded serialized `FileDescriptorProto` (`decodeFileDescriptor`).
- Generated ↔ dynamic bridges (`toDynamic` / `fromDynamic`) and conformant
  JSON/TextFormat fallbacks.
- Service metadata and lightweight client/handler adapters for `service`
  declarations.

Generated files import the runtime as `@import("pbz")` by default; see
`pbz_import` below. Output paths are always source-relative: `foo/bar.proto`
produces `foo/bar.pb.zig` (subject to `output_suffix` and `strip_proto_ext`).
When upgrading the generator, regenerate each importing module together with
its generated dependencies so they share the same generated API.

## Generator parameters

Pass with `--pbz_out=...` or `--pbz_opt=...` / `parameter` in `build.zig`.
Parameters are comma-separated `key=value` pairs. Unknown keys are rejected.

| Parameter | Aliases | Default | Meaning |
|---|---|---|---|
| `include_imports` | `emit_imports` | `false` | Generate code for every file in the request, not just `file_to_generate` (protoc passes imports as dependencies only) |
| `generated_info` | `annotate_code` | `true` | Populate `GeneratedCodeInfo` annotations (source spans) in the response |
| `pbz_import` | `runtime_import` | `pbz` | Module name used for `@import(...)` in generated files |
| `json` | `emit_json` | `true` | Emit JSON parse/stringify methods and options |
| `text` | `text_format`, `emit_text` | `true` | Emit TextFormat parse/format methods and options |
| `descriptor` | `emit_descriptor` | `true` | Emit the embedded descriptor, descriptor lookups, dynamic bridges, and conformant JSON/TextFormat fallbacks |
| `output_suffix` | — | `.pb.zig` | Suffix appended to the output file stem |
| `strip_proto_ext` | — | `true` | Strip `.proto` from the output stem before adding the suffix |
| `paths` | — | — | Accepted for protoc-gen-go compatibility; the only supported value is `source_relative` (output is always source-relative) |

Boolean parameters accept `true`/`false`; a bare key means `true`.

`descriptor=false` emits the binary methods and the selected fast JSON and
TextFormat methods. Expanded `Any` JSON and conformant fallback methods
require embedded descriptors.

### Lean generated code

Generated output is specialized per message for hot-path performance, which
makes it larger than descriptor-driven code. When binary size or compile time
matters more than the full API surface, use the existing generator parameters
instead of a separate profile:

| Goal | Parameters |
|---|---|
| No reflection, descriptors, dynamic bridge, or conformant fallbacks | `descriptor=false` |
| Binary-only messages (no JSON/TextFormat) | `descriptor=false,json=false,text=false` |
| No generated-code annotations | `generated_info=false` |

These switches only remove generated helpers; the wire format and the fast
JSON/TextFormat paths stay the same.

## Generated API families

Every message gets the families below. `X` is the message type.

### Binary

- `encode(allocator)` / `encodeInto(buffer)` / `encodeIntoAssumeCapacity(buffer)`
- `encodeIntoAssumeCapacityTrustedUtf8(buffer)` — skips UTF-8 validation
- `writeTo(writer)` / `writeToAssumeCapacity(writer)`
- `encodeDeterministic(...)` / `writeDeterministicTo(...)` /
  `writeDeterministicToAssumeCapacity(...)` — sorted map keys
- `encodedSize()` and `*Initialized` variants that validate required fields
- `decode(allocator, bytes)` / `decodeFromReader(allocator, reader)` —
  string/bytes payloads borrow the input
- `decodeReuse(allocator, bytes)` / `decodeOwnedReuse(allocator, bytes)` —
  refill an existing message, keeping repeated buffers
- `decodeKnownReuse(allocator, bytes)` — trusted same-schema path; caller
  pre-sizes repeated buffers; rejects unknown fields
- `decodeOwned(...)` / `decodeOwnedInitialized(...)` — arena-backed owning
  decode
- `mergeFrom(allocator, other)` — deep-copy merge

### JSON

- `jsonParse(allocator, text)` / `jsonParseWithOptions(...)`
- `jsonParseInitialized(...)` — validates required fields
- `jsonParseValue(allocator, arena, value)` /
  `jsonParseValueWithOptions(...)` — parse from an existing
  `pbz.json.Value` without reserializing
- `jsonParseConformant(...)` / `jsonParseConformantWithOptions(...)` — parse
  with the dynamic parser and the generated file's transitive descriptor graph
- `jsonStringify(writer)` / `jsonStringifyAlloc(allocator)` /
  `jsonStringifyWithOptions(...)` / `jsonStringifyAllocWithOptions(...)`

JSON options cover `ignore_unknown_fields`, proto-name field names,
always-print defaults, and enum numbers. Well-known types use their canonical
JSON forms.

### TextFormat

- `parseText(allocator, text)` / `parseTextWithOptions(...)`
- `parseTextInitialized(...)` / `parseTextConformant(...)` /
  `parseTextConformantWithOptions(...)`
- `formatText(...)` / `formatTextAlloc(...)` / `formatTextWithOptions(...)`

The fast parser handles line-oriented input. With descriptors enabled, complex
syntax and `ignore_unknown_fields` use the dynamic parser. The option skips
complete named fields, including nested messages and lists. The formatter
honors `print_unknown_fields`.

### Reusing descriptors for formats

`initFormatContext` prepares the generated module's descriptors and its
transitive imports. Pass the context in `.format_context` to reuse it across
conformant JSON, TextFormat and generated `Any` JSON calls.

```zig
var context = try person_pb.initFormatContext(allocator);
defer context.deinit();

const Person = person_pb.demo.Person;
var person = try Person.parseTextWithOptions(allocator, input, .{
    .format_context = &context,
    .ignore_unknown_fields = true,
});
defer person.deinit(allocator);
```

Prepare the context from the root generated module to use it for that module
and its generated imports. After initialization, concurrent readers can share
the context while its owner keeps it alive. Generated `Any` JSON also reuses
one lazily initialized context within a single call.

A context accepts only nodes from its generated descriptor graph. Passing a
context from another generated module returns `SchemaMismatch`, even when
the schemas use the same virtual filename. Conflicting same-name descriptors
within a graph also fail preparation.

Generated top-level well-known types use the same canonical JSON forms as
embedded fields: Timestamp and Duration strings, scalar wrappers, and
Struct/Value/ListValue objects and arrays.

### Zero-copy views and iterators

- `*FieldView` / `*BytesView` / `*StringView` — borrowed length-delimited
  views over the decode buffer
- `*FieldSlices` / `*BytesSlices` / `*StringSlices` — borrowed slices for
  encoded output
- `valuesPackedFixedView(bytes)` / `valuesPackedFixed32View(bytes)` — zero-copy
  packed fixed-width views
- `valuesPackedFixedSlices(...)` / `valuesPackedFixed32Slices(...)` /
  `valuesPackedBoolSlices(...)` — borrowed packed output
- `valuesPackedIterator(bytes)` — zero-allocation varint scans across packed or
  unpacked occurrences

### Unknown fields

- `unknownFields()` / `unknownFieldCount()` /
  `unknownFieldCountByNumber(number)`
- `unknownFieldNumbersAlloc(allocator)` /
  `unknownFieldNumberRunsAlloc(allocator)` — by-number query sidecars
- `unknownFieldsByNumberAlloc(...)` / `appendUnknownRaw(...)` /
  `clearUnknownFields()` / `clearUnknownFieldsByNumber(...)`
- `hasUnknownFieldNumber(number)`

### Ownership and lifecycle

- `init()` / `deinit(allocator)` / `clear(allocator)`
- `cloneOwned(allocator)` — deep clone into owned storage
- `adoptOwned(allocator)` / `adoptOwnedInto(allocator, owned_allocator)` —
  convert borrowed decode into arena-backed owned storage
- `validateRequired()` / `validateRequiredRecursive()`

See `docs/ownership.md` for the full ownership model.

### Descriptors, dynamic bridge, services

- `descriptor(file)` on messages, enums, services, and methods
- `toDynamic(allocator, file)` / `fromDynamic(allocator, file, dynamic)`
- `decodeFileDescriptor(allocator)` for the embedded descriptor
- Service metadata plus client/handler adapters for unary, client-streaming,
  server-streaming, and bidirectional-streaming shapes

## build.zig helper

```zig
const generated = pbz_build.generateProtobuf(b, .{
    .dependency = pbz_dep,
    .proto_files = &.{"proto/person.proto"},
    .include_paths = &.{"proto"},
    .parameter = "paths=source_relative,generated_info=false",
});
const person_pb = generated.addModule(b, "person_pb", "proto/person.proto", target, optimize, pbz_mod);
```

The helper runs the host build of `protoc-gen-pbz` even when the output
consumer targets another platform. Zig tracks the transitive input paths
reported by `protoc` so imported schema edits invalidate generated outputs.
The helper snapshots the available `.proto` paths in each include directory
so adding or deleting a higher-priority source also invalidates generation.

`output_suffix`, `strip_proto_ext`, and `pbz_import` provide typed defaults.
Explicit entries in `parameter` override those defaults for both generation
and `generatedFile()` or `addModule()`. Pass the source-relative name that
`protoc` sees to either lookup method. `zig build build-codegen-smoke` exercises
the helper from this repository and from a downstream package.

## Choosing fast paths

| Workload | Recommended API |
|---|---|
| Encode into a known-size buffer | `encodeIntoAssumeCapacity` |
| Encode into a writer with reserved capacity | `writeToAssumeCapacity` |
| Trusted UTF-8 input | `encodeIntoAssumeCapacityTrustedUtf8` |
| Repeated decode in a loop | `decodeReuse` / `decodeOwnedReuse` |
| Trusted schema, no unknown fields | `decodeKnownReuse` |
| Borrow payloads from a stable buffer | `decode` + `*View`/`*Slices` |
| JSON from an already-parsed tree | `jsonParseValueWithOptions` |

All of these are public APIs exercised by `examples/generated_performance.zig`
and by the cross-language benchmark matrix (`bench/COVERAGE.md`).
