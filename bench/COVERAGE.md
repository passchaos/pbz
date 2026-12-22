# pbz C++/Rust/Go comparison coverage

This file is the working audit checklist for the goal of making pbz exceed the
commonly used C++ and Rust protobuf implementations in both generated-type
functionality and measured hot-path performance.

## Current success criteria

- Generated Zig code should be used in a C++/Rust-style workflow: compile `.proto`
  to concrete Zig message types, import the generated module, and work with
  package namespaces and plain Zig structs.
- Generated Zig should cover the protobuf feature surfaces exercised by the
  examples and benchmarks: scalar fields, strings/bytes, repeated fields, maps,
  nested messages, oneof, proto3 optional presence, proto2 groups/extensions,
  imports, enums, JSON, TextFormat, descriptors, services, and selected well
  known types.
- The fastest relevant public pbz path should beat Rust `prost`, Rust
  `quick-protobuf`, C++ protobuf, and Go protobuf for every parsed comparison row
  in `bench/summarize_compare.py`. The default matrix may include zero-copy
  borrowed paths; `--exclude-zero-copy` tracks owning/contiguous paths
  separately, and any residual fair-mode gap must be listed explicitly in the
  checked-in results snapshot.
- Performance wins should come from public generated or runtime APIs rather than
  benchmark-only hand-written code wherever possible.
- Generated JSON parsing should avoid avoidable reserialization of nested
  `std.json.Value` subtrees; nested generated messages now parse directly from
  pre-parsed JSON values via `jsonParseValueWithOptions`.

## Completion audit against the broad project goal

The standing user goal is broader than any single benchmark increment:

> Continue optimizing pbz until it fully surpasses the C++ protobuf library; if
> the code structure is unreasonable, refactor it.

Do **not** treat this checklist as complete merely because a recent benchmark
run passed.  The project can only claim completion after each requirement below
has current, repository-verifiable evidence:

| Requirement | Current evidence | Audit status |
|---|---|---|
| Generated-code workflow is C++/Rust-style and ergonomic. | `examples/generated_types.zig`, `examples/generated_imports.zig`, `examples/generated_groups.zig`, `examples/generated_required.zig`, `examples/generated_defaults.zig`, `examples/generated_extensions.zig`, `examples/generated_identifiers.zig`, `examples/generated_enum_alias.zig`, `examples/generated_json_names.zig`, `examples/generated_messageset.zig`, `examples/generated_map_keys.zig`, `examples/generated_nested_types.zig`, `examples/generated_unpacked.zig`, `examples/generated_public_imports.zig`, `examples/generated_proto3_optional.zig`, `examples/generated_merge_semantics.zig`, `examples/generated_clone_owned.zig`, `examples/generated_unknown_mutation.zig`, `examples/generated_closed_enum.zig`, `examples/generated_recursive.zig`, `examples/generated_streaming.zig`, and `build.zig`'s `generateProtobuf` helper exercise checked-in and build-generated modules. | Covered for the examples in this repo; continue expanding when new schema shapes are added. |
| Generated/runtime functionality covers protobuf surfaces used by examples, benchmarks, and conformance. | `zig build check` runs library tests, examples, summarizer self-test, and conformance smoke; `examples/dynamic_editions_features.zig` covers dynamic protobuf editions feature interactions; `examples/dynamic_weak_imports.zig` covers present and missing proto2 weak-import loader behavior; `tools/run_conformance.sh` records upstream Binary/JSON/TextFormat conformance against protobuf 36.2 with zero skips and zero unexpected failures. | Strong for current covered surfaces; not a proof of every possible protobuf edge case. |
| Parsers and decoders are fuzzed for memory safety and error-path correctness. | `zig build fuzz` runs the standalone `pbz-fuzz` executable over the wire reader, descriptor decoder and descriptor-set decoder, `.proto` parser, dynamic binary/JSON/TextFormat parsers (including registry-backed imports and WKT types), generated `Person` binary decode/encode, `decodeReuse`/`decodeOwnedReuse`, generated JSON/TextFormat parsers, proto2 extensions/MessageSet dynamic decoding, editions feature schemas (implicit/explicit presence, packed/expanded repeated, closed enums, delimited messages), JSON/TextFormat option variants, and unknown-field sidecar queries with mutated valid fixtures and uniform random input; `zig build check` runs a 20k-iteration seed-0 pass. A 15.2M-iteration multi-seed audit found and fixed a TextFormat EOF out-of-bounds read, an octal-escape overflow, a dynamic map-entry double-free, and a lexer lookahead panic on unterminated strings. | Covered for the current fuzz targets; extend targets when new parsers are added. |
| Editions feature semantics are enforced. | The parser matches protoc 36.2: it rejects edition-2024 options (`default_symbol_visibility`, `enforce_naming_style`) in older editions, edition-2026 `enforce_proto_limits` before 2026, `cc_enable_arenas` in edition 2026+, and feature options on entity types the feature does not target (for example file-level `enforce_proto_limits` or message-level `field_presence`). Edition defaults are applied from descriptor.proto: 2024 files default to STYLE2024 + EXPORT_TOP_LEVEL, and 2026 files default to STYLE2026 + STRICT visibility + PROTO_LIMITS2026. STYLE2026 adds the generated-name collision rule (`has_`/`get_`/`set_`/`clear_` prefixes and `_value` suffixes when the unprefixed name exists). PROTO_LIMITS2026 enforces 1500 fields/message, 1000 real oneofs/message, 1200 fields/oneof, and 1700 values/enum with per-scope opt-out. Feature inheritance is resolved for partial feature sets: explicitly set features win, everything else comes from the enclosing file scope, and descriptor round-trips preserve that distinction. The registry/loader enforce file-level symbol visibility, and editions group syntax is rejected. Tests live in `src/parser.zig`, `src/schema.zig`, `src/descriptor.zig`, and `src/loader.zig`. | Covered for visibility, feature introduction/removal gating, naming style (including STYLE2026 collisions), proto limits, feature targets and inheritance, and editions group rejection. |
| Generated Zig code is validated by the upstream conformance suite. | `tools/run_conformance.sh` builds `pbz-conformance-generated`, which runs the `protobuf_test_messages.*` binary tests through generated Zig types, normalizes responses through the registry-aware dynamic encoder, and bridges JSON/TextFormat through the dynamic path. Result: 2817 binary/JSON successes and 445 TextFormat successes with zero failures against protobuf 36.2. The opt-in `PBZ_CONFORMANCE_GENERATED_JSON=1` audit runs JSON entirely through generated code and also passes 2817/2817. The `PBZ_CONFORMANCE_GENERATED_TEXT=1` audit runs generated TextFormat parse/format and also passes 445/445: the fast line-oriented parser falls back to the conformant dynamic parser, and the generated formatter honors `print_unknown_fields`. A forward-compat probe of the JSON cases added in v37.0-rc3 passes: the five new valid Timestamp inputs (leap-day `2000-02-29`, day-shifting `+02:00`, min/max boundary offsets, and `-11:30` complex offset) parse to the exact expected seconds, and the new duplicate field/oneof cases are covered by pbz's strict duplicate rejection, which those tests accept as an alternative outcome. | Binary, JSON, and TextFormat are all covered through generated code. |
| pbz beats tracked baselines on every parsed row. | `bench/results/2026-11-12-linux-x86_64.md` records the final three-round gate on pinned CPU 3 against C++ protobuf 36.2, upb 36.2, prost 0.14.6, quick-protobuf 0.8.1, and Go protobuf v1.36.12/Go 1.27.4. Both the mixed matrix and the fair matrix (`--exclude-zero-copy`) report "All parsed cross-language rows are pbz wins." The six rows that trailed in the pre-optimization gate now lead: `ScalarMix JSON parse` 1.42x, `TextBytes JSON stringify` 1.20x, `TextBytes JSON parse` 1.05x vs upb; `packed fixed64 encode` 1.04x, `packed sfixed64 encode` 1.05x, `packed sfixed64 decode` 1.04x vs C++. Largebytes owned decode is E-core sensitive (0.70x vs C++ on an E-core; on a P-core pbz is 1.76x faster than C++ 36.2 and 1.01x vs upb). The lean JSON value tree, fused integer scanning, length-guarded key comparisons, and pre-sized stringify buffer remain in place. | Covered by same-core best-of-runs evidence with no residual rows. |
| Performance wins come from public APIs, not benchmark-only one-offs. | `bench/summarize_compare.py` chooses public generated/runtime rows such as `encodeIntoAssumeCapacity`, `writeToAssumeCapacity`, `decodeKnownReuse`, field views/slices, packed iterators, and unknown-field sidecars; `examples/generated_performance.zig` demonstrates those APIs outside the benchmark harness. | Covered for the current matrix; new rows must keep using public APIs. |
| JSON parsing avoids avoidable nested reserialization. | Generated nested-message JSON parsers use `jsonParseValueWithOptions`; complex JSON and proto-name JSON rows are in the cross-language matrix. `src/json_value.zig` replaces the two-pass `std.json.Value` DOM with a lean protobuf-specific value tree that borrows strings/keys from one arena-owned input copy, rejects duplicate keys, and enforces the upstream 100-container nesting limit required by the protobuf 36.2 `StructDeepNesting`/`ValueDeepNesting`/`ListValueDeepNesting` conformance tests. Generated fill also tracks seen fields, oneofs, and extension fields with a comptime `StaticBitSet`, rejecting the same field through different accepted spellings (`big_delta`/`bigDelta`), two different members of one oneof, and duplicate extension keys including the full-name/leaf-alias pair. Generated fields typed as `Timestamp`, `Duration`, `FieldMask`, `Empty`, a wrapper type, or `Struct`/`Value`/`ListValue` now use the canonical WKT JSON forms instead of generic message objects. The opt-in `PBZ_CONFORMANCE_GENERATED_JSON=1` audit mode parses and stringifies the conformance suite through generated code and now passes 2817/2817 plus 445/445 TextFormat with zero failures. Generated `Any` JSON shares a lazily prepared registry of the embedded descriptors and imports across a JSON call. Callers can supply a prepared registry context across calls. | Nested reserialization, the generic DOM pass, JSON recursion limits, generated duplicate-spelling gaps, extension duplicate keys, and all generated WKT JSON forms are covered. |
| Code structure remains maintainable. | `src/codegen.zig` is now a ~1.8k-line hub over phase modules `src/codegen/{decl,encode,decode,lifecycle,extension,validate,view,json,text}_emit.zig` plus `{plugin,service,enum,tests}.zig`; `zig build check-generated-examples` confirms the generated output is byte-identical after the split, and all codegen tests pass. `bench/pbz_bench.zig` is now a 2.1k-line orchestration file over `bench/{fixtures,generated,packed,dynamic,json,unknown,maps}.zig`; a Debug smoke run emits the same 562 benchmark rows in the same order before and after the split. `bench/run_compare.sh` has `PBZ_COMPARE_CPUSET` so noisy benchmark gating does not require ad-hoc command wrappers. The inline test tails of `descriptor`, `dynamic`, `parser`, `json`, `wire`, and `registry` now live in `<module>_tests.zig`; `zig build test` discovers them through a `test` import in each module. `zig build fmt-check` (part of `zig build check`) enforces `zig fmt --check` on hand-written sources. | Codegen, benchmark, and test-suite monolith splits complete; formatting gate in place. |
| `FileDescriptorSet` decode/encode round-trips protoc 36.2 output. | Every protoc-produced `--include_imports` descriptor set for the 161 compilable corpus files decodes and re-encodes with zero errors, including `packed = false` on non-packable fields, proto2 oneof defaults, MessageSet extension ranges without field 4, `proto3_optional` option extensions, explicit `local`/`export` visibility, map-entry `json_name`, original `default_value` literal text, explicit `false` options, unknown custom option extension payloads inside descriptor `Options` messages, unknown custom feature extensions inside `FeatureSet`, and protoc's nested-type ordering (collapsed map-entry messages re-emitted at their original positions). After removing only empty `options {}`/`features {}` blocks, all 161 re-encoded sets are text-identical to protoc's. | Lossless for modeled fields, custom payloads, and ordering; empty options/features messages are omitted. |
| Strict custom-option validation matches protoc 36.2. | `LoadOptions{ .validate_custom_options = true }` (via `loadMemoryWithOptions`, `loadDirWithOptions`, or `loadPathWithOptions`) rejects options whose `(extension)` name does not resolve to a declared extension of the matching `*Options` message or `FeatureSet`, including nested extension segments (`(a).(b).field`) and scoped relative names, and rejects unknown plain option names against the built-in whitelist while still accepting `features` aggregates and `feature_support.edition_introduced` sub-field assignments. Differential over the 183-file protobuf 36.2 corpus: 161 accepted / 22 rejected, exactly matching protoc with zero disagreements. Default loaders keep uninterpreted options for tooling. | Opt-in protoc parity; default behavior intentionally permissive. |
| `.proto` source parsing matches protoc 36.2 across the upstream corpus. | All 183 `.proto` files under protobuf 36.2's `src/` and `editions/` trees parse with `pbz.ProtoParser`, including files that exercise custom FeatureSet extensions (`features.(pb.cpp).string_type`), `local`/`export` visibility modifiers, `[packed = false]` on non-packable fields, proto2 oneof defaults, `-0x8000000000000000` int64 defaults, scoped MessageSet extension numbers, and oneof-scoped naming styles. The parser-level differential has zero false rejections against `protoc` 36.2. | Parser-level parity; semantic option interpretation differences are listed under remaining non-goals. |
| The comparison is not overclaimed beyond covered workloads. | "Remaining non-goals / open audit items" below records limits: finite workload matrix, non-vendored full conformance runner, API differences for C++ unknown-field decode, trusted `decodeKnownReuse`, and hardware-sensitive benchmark results. Historical pre-optimization residual rows remain recorded in `bench/results/2026-11-12-linux-x86_64.md`; the superseding post-optimization gate has no residual rows. | Not complete.  These limits mean the broad goal remains active unless a future audit closes or explicitly scopes them. |

## Verification commands

Run the protoc corpus differential (source parsing, strict options, and
descriptor round-trip against the pinned protobuf release):

```sh
tools/run_corpus_differential.sh
```

Run the local generated/dynamic baseline:

```sh
zig build bench -Doptimize=ReleaseFast
```

Run the full cross-language comparison and fail on any parsed loss:

```sh
bench/run_compare.sh 2>&1 | tee /tmp/pbz-compare.log
python3 bench/summarize_compare.py /tmp/pbz-compare.log --fail-on-loss
```

The default matrix includes zero-copy borrowed slices/views. For a
semantically owning/contiguous comparison, add `--exclude-zero-copy`:

```sh
python3 bench/summarize_compare.py /tmp/pbz-compare.log --fail-on-loss --exclude-zero-copy
```

If unrelated machine load makes per-row timings unstable, set
`PBZ_COMPARE_CPUSET` so every compared implementation runs on the same CPU set.
If `GOMAXPROCS` is unset, `bench/run_compare.sh` derives it from that CPU set
for the Go baseline:

```sh
PBZ_COMPARE_CPUSET=3 bench/run_compare.sh 2>&1 | tee /tmp/pbz-compare.log
```

The latest accepted full-gate evidence is the cumulative
`bench/results/2026-11-12-linux-x86_64.md`: its original sections used
protobuf 35.1, and the 2026-11-14 post-optimization section records the final
three-round gate on pinned CPU 3 against protobuf 36.2 (C++/upb), prost
0.14.6, quick-protobuf 0.8.1, and Go protobuf v1.36.12 with Go 1.27.4. Both
mixed mode and fair mode (`--exclude-zero-copy`) report:

```text
All parsed cross-language rows are pbz wins.
```

The six rows that were still behind in the pre-optimization gate now lead:

```text
ScalarMix JSON parse     pbz  880.98 ns vs upb 1250.48 ns (1.42x)
TextBytes JSON stringify pbz  284.75 ns vs upb  342.09 ns (1.20x)
TextBytes JSON parse     pbz  497.62 ns vs upb  522.55 ns (1.05x)
packed fixed64 encode    pbz   60.30 ns vs C++   62.91 ns (1.04x)
packed sfixed64 encode   pbz   59.79 ns vs C++   62.57 ns (1.05x)
packed sfixed64 decode   pbz   62.90 ns vs C++   65.28 ns (1.04x)
```

The same audit pass also kept these functional coverage gates green:

```sh
zig build check
zig build test
zig build examples
zig build check-generated-examples
zig build fmt-check
zig build conformance-smoke
python3 bench/summarize_compare.py --self-test
git diff --check
```

## Cross-language benchmark matrix

`bench/summarize_compare.py` currently tracks 417 workloads. The parsed baselines
include:

- Rust `prost`
- Rust `quick-protobuf`
- C++ protobuf generated binary encode/decode plus JSON/TextFormat util paths
- upb C-runtime binary encode/decode, deterministic/packed/map, and JSON paths
- Go protobuf generated binary encode/decode plus protojson/prototext paths

The matrix includes:

- binary encode/decode
- deterministic binary encode
- unknown-field count-by-number against C++ `UnknownFieldSet` count
- scalar mix encode/decode plus generated ScalarMix JSON stringify/parse
- string/bytes and repeated string/bytes encode/decode, including borrowed
  length-delimited output slices, plus generated TextBytes JSON stringify/parse
  coverage for string fields, bytes base64, repeated string, and repeated bytes
  base64 roundtrips
- large bytes and repeated large bytes encode/decode
- proto3 optional presence plus oneof encode/decode and JSON stringify/parse
- complex nested message / oneof / map-message encode/decode
- complex JSON stringify/parse, including proto-name field-name output/input
- `google.protobuf.Any` containing a well-known-type JSON value stringify/parse,
  including embedded zero/escaped-input parse/explicit-plus parse/short-fraction parse/positive/micro/nano/integer-negative/fractional-negative/min-max-bound `Duration`, non-empty/escaped-input parse/number-exponent parse/surrogate-pair value parse/surrogate-pair key parse and empty `Struct`, object/escaped-object parse/object-number-exponent/object-surrogate-pair value parse/object-surrogate-pair key parse/list/escaped-list/surrogate-list/string-scalar/escaped-string-scalar/surrogate-string-scalar/number-exponent/negative-number `Value` (including default-like scalar and empty object/list kinds), camel-case, escaped JSON parse input, and empty `FieldMask`, escaped-input parse/short-fraction parse/micro/nano/offset/min/pre/post/max-bound `Timestamp`, canonical `Empty`, 64-bit min/zero/positive/number-input parse/numeric-exponent parse/negative/max `Int64Value`, negative/zero/positive finite/string-input parse/numeric-exponent parse `DoubleValue`, non-finite `DoubleValue` (`NaN`, `Infinity`, `-Infinity`), negative/zero/positive finite/string-input parse/numeric-exponent parse `FloatValue`, non-finite `FloatValue` (`NaN`, `Infinity`, `-Infinity`), min/zero/positive/string-input parse/numeric-exponent parse/negative/max `Int32Value`, zero/normal/string-input parse/numeric-exponent parse/max unsigned `UInt32Value`, zero/normal/number-input parse/numeric-exponent parse/max unsigned `UInt64Value`, true/false `BoolValue`, non-empty/escape-input parse/surrogate-pair parse/empty `StringValue`, padded-standard/base64url/unpadded-base64 parse/empty `BytesValue`, and recursive nested `Any` payloads
- direct zero, escaped-input parse, explicit-plus parse, short-fraction parse, positive, micro, nano, integer-negative, fractional-negative, min-bound, and max-bound `google.protobuf.Duration` JSON stringify/parse
- direct non-empty, escaped-input parse, and empty `google.protobuf.FieldMask` JSON stringify/parse
- direct escaped-input parse, short-fraction parse, micro, nano, timezone-offset parse, min-bound, pre-epoch, post-epoch, and max-bound `google.protobuf.Timestamp` JSON stringify/parse
- direct `google.protobuf.Empty`, non-empty/escaped-input parse/number-exponent parse/surrogate-pair value parse/surrogate-pair key parse/empty `Struct`, object/escaped-object parse/object-number-exponent/object-surrogate-pair value parse/object-surrogate-pair key parse/list/escaped-list/surrogate-list/string-scalar/escaped-string-scalar/surrogate-string-scalar/number-exponent/negative-number `Value` (including default-like scalar and empty object/list kinds), and escaped/surrogate-pair/non-empty/empty `ListValue` JSON stringify/parse
- direct scalar wrapper JSON stringify/parse for `DoubleValue`, `FloatValue`,
  min/zero/positive/number-input parse/numeric-exponent parse/negative/max `Int64Value`, zero/normal/number-input parse/numeric-exponent parse/max `UInt64Value`, min/zero/positive/string-input parse/numeric-exponent parse/negative/max `Int32Value`, zero/normal/string-input parse/numeric-exponent parse/max `UInt32Value`, true/false `BoolValue`, plus negative/zero/positive finite, finite string-input parse, numeric-exponent parse, and non-finite `DoubleValue` and `FloatValue` (`NaN`, `Infinity`, `-Infinity`),
  non-empty/escape-input parse/surrogate-pair parse/empty `StringValue`, and padded-standard/base64url/unpadded-base64 parse/empty `BytesValue`
- complex TextFormat format/parse
- simple JSON stringify/parse, including generated `map<string, int32>` surrogate-pair key parse, generated null-field parse, generated ignore-unknown parse, generated enum-name parse, generated ScalarMix JSON stringify/parse, generated always-print default-value stringify, generated enum-number stringify, generated proto-name stringify, generated proto-name parse, generated open-enum numeric parse, generated integer numeric-exponent token parse, generated quoted numeric string parse, and generated TextBytes JSON stringify/parse for bytes base64 and repeated string/bytes fields
- simple TextFormat format/parse
- packed int32 encode/decode
- packed fixed32/fixed64/sfixed32/sfixed64/float/double encode/decode
- packed uint64/uint32/int64/sint32/sint64/bool/enum encode/decode
- large `map<string, int32>` encode/decode and generated LargeMap JSON
  stringify/parse
- shuffled large `map<string, int32>` deterministic encode against C++/Go

The local `zig build bench` output also includes generated/dynamic
unknown-field stress decode and count-by-number query rows, plus generated and
dynamic raw-field-number / compact run sidecar count rows for callers that
repeatedly query preserved unknown fields by number. `bench/run_compare.sh` now emits
C++ `UnknownFieldSet` stress decode/count rows; the count-by-number row is in
the fail-on-loss matrix against pbz's compact run sidecar, while the decode row
remains manual context because C++ exposes parsed unknown fields and pbz
preserves exact raw-field byte slices.

## Generated performance APIs now used by the matrix

The benchmark’s fastest pbz paths are intentionally backed by generated/runtime
APIs:

- `encodeIntoAssumeCapacity(buffer)`
- `encodeIntoAssumeCapacityTrustedUtf8(buffer)`
- `writeToAssumeCapacity(writer)`
- `writeDeterministicToAssumeCapacity(allocator, writer)`
- `decodeReuse(allocator, bytes)`
- `decodeKnownReuse(allocator, bytes)` for trusted same-schema hot paths
  including packed-only repeated scalar and open-enum messages where the caller
  reuses a correctly-sized destination buffer
- `decodeOwned` / `decodeOwnedReuse` / `adoptOwned` for arena-backed owned
  decode; `adoptOwnedInto(allocator, owned_allocator)` shares one arena across
  nested messages so nested payloads do not pay a separate arena allocation
- `*FieldView` / `*BytesView` / `*StringView` for length-delimited views
- `*FieldSlices` / `*BytesSlices` / `*StringSlices` for borrowed
  length-delimited output
- `valuesPackedFixedView(bytes)` / `valuesPackedFixed32View(bytes)` for
  fixed-width packed zero-copy views
- `valuesPackedFixedSlices(header, values)` / `valuesPackedFixed32Slices(...)`
  for borrowed fixed-width packed output
- `valuesPackedBoolSlices(header, values)` for borrowed packed bool output
- `valuesPackedIterator(bytes)` for zero-allocation varint scans across every
  packed or unpacked occurrence of the repeated field
- `pbz.wire.rawFieldNumbersAlloc(fields)` plus
  `pbz.wire.rawFieldNumberCount(numbers, number)` for repeated by-number
  queries over exact raw unknown-field storage without re-decoding every tag
- `pbz.wire.rawFieldNumberRunsAlloc(fields)` plus
  `pbz.wire.rawFieldNumberRunCount(runs, number)` for compact, sorted run
  sidecars when repeated unknown fields contain many duplicate numbers
- `DynamicMessage.unknownFieldNumbersAlloc(allocator)` and
  `DynamicMessage.unknownFieldNumberRunsAlloc(allocator)` for the same repeated
  by-number query pattern over dynamic messages without re-decoding raw tags

`examples/generated_performance.zig` demonstrates these APIs outside the
benchmark harness.

## Functional coverage evidence

- `examples/generated_types.zig` shows C++/Rust-style concrete generated type
  usage and package namespace access.
- `examples/generated_performance.zig` shows generated fastest-path APIs.
- `examples/generated_advanced.zig` covers package namespaces, enums, nested
  messages, oneof, maps with message values, JSON/TextFormat, and service
  metadata.
- `examples/generated_imports.zig` covers generated imports and typed imported
  singular/repeated/map/oneof message fields.
- `examples/generated_groups.zig` covers proto2 group fields.
- `examples/generated_required.zig` covers generated proto2 required-field
  initialization gates for binary, deterministic binary, JSON, and TextFormat.
- `examples/generated_defaults.zig` covers generated proto2 default values,
  explicit has-bit behavior, JSON null reset semantics, and TextFormat
  round-trips.
- `examples/generated_extensions.zig` covers generated proto2 extension metadata,
  typed scalar/message/enum accessors, packed repeated extension values,
  JSON/TextFormat extension names, and recursive required-field validation
  through extension payloads.
- `examples/generated_identifiers.zig` covers generated quoting for proto names
  that collide with Zig keywords, primitive type names, and top-level test
  declarations while preserving protobuf JSON/TextFormat names.
- `examples/generated_enum_alias.zig` covers generated enum aliases, including
  alias constants, canonical JSON/TextFormat output, alias JSON/TextFormat input,
  and enum-number JSON output.
- `examples/generated_json_names.zig` covers generated explicit `json_name`
  metadata, default JSON spelling, proto-name JSON output, JSON input aliases,
  null reset semantics, and TextFormat proto-name behavior.
- `examples/generated_messageset.zig` covers generated proto2 MessageSet
  extension helpers, start-group wire preservation, JSON/TextFormat extension
  mapping, and required-field validation through MessageSet payloads.
- `examples/generated_map_keys.zig` covers generated map fields with non-string
  keys (`int32`, `bool`, `int64`, `uint64`), protobuf JSON string-key
  conversion, deterministic binary round-trip, and TextFormat round-trip.
- `examples/generated_nested_types.zig` covers generated nested message/enum
  type references, repeated nested messages, map values, oneof nested-message
  arms, JSON proto-name input, and TextFormat round-trip.
- `examples/generated_unpacked.zig` covers generated repeated scalar
  `[packed = false]` encoding, parser merging of packed and unpacked
  occurrences, JSON round-trip, and TextFormat round-trip.
- `examples/generated_public_imports.zig` covers generated public-import chains,
  re-exported type references, binary round-trip, JSON round-trip, proto-name
  JSON input, and TextFormat round-trip.
- `examples/generated_proto3_optional.zig` covers generated proto3 optional
  fields as source-level plain fields plus `has_*` bits instead of leaking
  protoc's descriptor-only synthetic oneofs, including binary, JSON null,
  TextFormat, merge, and borrowed view helpers.
- `examples/dynamic_public_imports.zig` covers dynamic registry public-import
  chain lookup and binary/JSON round-trips through public re-exported types.
- `examples/dynamic_editions_features.zig` covers dynamic protobuf editions
  feature interactions: explicit/implicit/legacy-required presence,
  packed-vs-expanded repeated scalar encoding, delimited message encoding,
  relaxed UTF-8 strings, reflection file/message/field/oneof/enum/enum-value/service/method/extension-range feature metadata and FeatureSet/FeatureSetDefaults accessors, cross-file extension owner-file feature defaults for dynamic binary/JSON/TextFormat/reflection paths, closed enum unknown preservation, and TextFormat
  round-trip.
- `examples/dynamic_defaults.zig` covers dynamic proto2 default values,
  explicit presence via `has`, `getOrDefault`, enum-name helpers, JSON null
  reset behavior, TextFormat parsing, and imported enum defaults resolved
  through a registry.
- `examples/dynamic_enum_alias.zig` covers dynamic enum alias parsing,
  reflection alias metadata lookup/access/index, and canonical JSON/TextFormat output for
  singular, repeated, and map enum fields.
- `examples/dynamic_groups.zig` covers dynamic proto2 group fields, repeated
  groups, JSON/TextFormat round-trips, singular group merge semantics, and
  unknown group preservation.
- `examples/dynamic_weak_imports.zig` covers dynamic loader/registry behavior
  for present and missing proto2 weak imports, including reflection missing-weak lookup/enumeration/index metadata, descriptor-set
  preservation, usable local fields when a weak import is absent, and
  registry-backed binary/JSON/TextFormat round-trips when the weak import is
  present.
- `examples/registry_loader.zig` covers public in-memory and filesystem schema
  loading (`MemorySourceTree` and `loadDir`), recursive imports, message/service
  and method lookup, reflection typed file option/import/dependency metadata, import-kind dependency index/option-dependency metadata and import-chain lookup/accessors/index, registry-backed dynamic
  JSON output, plus C++ DescriptorPool parity for rejecting duplicate descriptor
  symbols assembled programmatically.
- `examples/dynamic_reserved_text.zig` covers reserved field names/ranges in
  dynamic schemas, descriptor round-trips, parser rejection of reserved
  declarations, and TextFormat's protobuf-compatible reserved-name ignore
  semantics.
- `examples/dynamic_messageset.zig` covers dynamic proto2 MessageSet
  encode/decode, reflection MessageSet wire-format metadata, JSON/TextFormat extension mapping, payload-before-type-id
  parsing, and unknown MessageSet item preservation.
- `examples/generated_merge_semantics.zig` covers generated binary decode merge
  semantics for repeated singular messages, repeated fields, map last-wins,
  oneof last-wins, and decode reuse.
- `examples/generated_clone_owned.zig` covers generated deep-clone ownership
  handoff for nested messages, repeated message slices, map values, oneof
  payloads, and exact raw unknown fields.
- `examples/generated_unknown_mutation.zig` covers generated unknown-field
  append/query/clear APIs, by-number extraction, sidecar counts, exact raw-byte
  round-trip, and invalid raw-field rejection.
- `examples/dynamic_message.zig` covers dynamic runtime schema usage,
  repeated/map/oneof mutation, field, oneof presence, and map-entry query/clear helpers,
  deterministic encode/decode, decode reuse clearing semantics for absent fields, and dynamic
  unknown-field query/mutation APIs including append, by-number extraction,
  sidecar counts, clear, and invalid raw-field rejection.
- `examples/dynamic_json_options.zig` covers dynamic JSON parse/stringify
  options: ignore-unknown parsing, proto-name field output/input,
  always-print default values, enum-number output, and duplicate-key
  rejection.
- `examples/dynamic_text_options.zig` covers dynamic TextFormat formatting
  options: enum-number output, custom indentation, unknown-field printing, and
  numeric enum input.
- `examples/generated_closed_enum.zig` covers generated proto2 closed-enum
  unknown numeric preservation into raw unknown fields, including singular,
  repeated, and packed repeated inputs.
- `examples/generated_recursive.zig` covers generated self-recursive schemas,
  including raw-payload singular recursion, typed repeated recursion, and
  generated decode recursion-limit propagation.
- `tools/check_generated_examples.py` and `zig build check-generated-examples`
  regenerate every checked-in `examples/generated/*.pb.zig` module from
  `examples/proto/*.proto` and fail on drift.
- `src/pbz_fuzz.zig` and `zig build fuzz` provide a deterministic standalone
  fuzzer for the wire reader, descriptor decoder and descriptor-set decoder,
  `.proto` parser, dynamic binary/JSON/TextFormat parsers (including
  registry-backed imports and WKT types), generated `Person` binary
  decode/encode, `decodeReuse`/`decodeOwnedReuse`, generated JSON/TextFormat
  parsers, proto2 extensions/MessageSet dynamic decoding, editions feature
  schemas, JSON/TextFormat option variants, and unknown-field sidecar queries.
  `zig build fuzz-smoke` runs a 20k-iteration seed-0 pass as part of
  `zig build check`.
- `tools/generate_conformance_messages.sh` and `zig build conformance-generated`
  generate the upstream `test_messages_proto2`, `test_messages_proto3`, and
  editions golden message modules from the conformance source cache.
  `src/pbz_conformance_generated.zig` runs binary conformance requests through
  those generated types, validates required fields, normalizes binary responses
  through the registry-aware dynamic encoder, and uses the same dynamic path for
  JSON/TextFormat input and output.
- `examples/generated_streaming.zig` covers generated service client/handler
  adapters over a transport abstraction for unary, client-streaming,
  server-streaming, and bidirectional-streaming RPC shapes, plus generated
  service/method option metadata such as `deprecated` and `idempotency_level`.
- `examples/descriptors_codegen.zig` covers descriptor encode/decode,
  descriptor sets, source-code info lookup/enumeration/accessors/path-span coordinate/index plus comment presence and detached-comment index, uninterpreted custom options,
  service/method options including idempotency levels, direct codegen, plugin
  request generation, and generated-code info annotation lookup/accessors/path index.
- `examples/reflection_facade.zig` covers the public reflection facade over
  registry descriptors and dynamic messages, including typed get/set/add/get-default, field-value record accessors/index and dynamic/default value tags/accessors,
  and clear helpers across all scalar families, present-field listing/access/index, immediate
  type-checked writes, typed repeated scalar access/index/replacement across all scalar families, repeated enum descriptor/name lookup, repeated field replacement/reordering/removal, typed singular/repeated message/group creation/access/mutation including typed repeated element access, field scalar/kind/declared-type/cpp-type-name/cpp-type/cardinality/optional-keyword/weak/lazy/debug-redact/ctype/jstype/retention/targets/index/wire-type/encoded-wire-type/direct-containing/containing/extendee/oneof/direct-owner/index metadata, lowercase/camelcase/JSON field-name lookup/output, map-entry descriptor metadata, map
  last-wins mutation, map key/value metadata, map size/key/value/entry enumeration/access/index, map key lookup, repeated/map enum-name lookup, JSON-name field lookup/output/explicitness, explicit/effective typed default/index metadata and default-value accessors plus enum default value/name lookup, field presence/packing/packed-override/reserved range/name lookup/enumeration/index/explicit-end/descriptor-aware accessor metadata,
  message/enum legacy-json-conflict metadata, feature-support lifecycle metadata/accessors/presence, ordered file/message/nested-type/enum/service descriptor enumeration/index lookup plus descriptor-named index aliases, file/message-local descriptor/value lookup/index, descriptor name/full-name/containing-file/containing-type/value-owner/direct field-type identity and placeholder metadata lookup,
  file metadata/import/dependency/import-kind dependency index/import-chain/symbol-containing-file lookup, enum descriptor/value registry lookup/direct-owner and enum-name writes, oneof field enumeration/index plus descriptor-direct oneof field access/index and oneof
  lookup/fields/presence/inspection/clearing plus real-vs-synthetic proto3-optional oneof/direct-owner/index metadata, imported message fields, descriptor option slices/access/index/value introspection and typed option lookup,
  file-local service lookup, registry field/oneof/method lookup, service/method owner/type/direct-type/deprecation metadata lookup, extension descriptor lookup, dynamic merge/copy/clone, unknown-field
  query/mutation, number-run index, payload access, and record accessors, required-field initialization checks, binary, and JSON round-trips.
- `examples/ownership_patterns.zig` covers arena-style ownership patterns for
  generated and dynamic messages, clone-to-long-lived-allocator handoff for
  both generated and dynamic messages, and generated decode reuse.
- `examples/proto2_extensions.zig` covers proto2 extension parsing, extension
  range declarations/verification, repeated message extensions with recursive
  required-field validation, reflection extension/all-extensions/containing-file/range/declaration/full-name/extendee/scope/containing-type lookup/enumeration/index and lowercase/camelcase/printable name lookup, extension-range bounds/explicit-end/verification/declaration metadata and range/declaration enumeration/index, descriptor round-trips,
  JSON/TextFormat extension mappings, and unknown preservation.
- `examples/well_known_types.zig` covers selected well known types, including
  Timestamp, Duration, FieldMask emptiness/path presence/access/index, Empty JSON allocation helper, Struct emptiness/field presence/access/index/equality, Value equality/typed accessors, ListValue emptiness/presence/access/index/equality, scalar and
  bytes wrappers, standalone `Any` JSON mapping for embedded WKT payload
  values, descriptor well-known-type reflection, and WKT wire round-trips.
- `examples/any_dynamic.zig` covers custom dynamic-message `Any`
  pack/unpack with registry lookup, custom type URL prefixes, type-url matching, required-field
  validation on pack and unpack, and type mismatch errors.
- `examples/any_type_url.zig` covers custom `Any` type URL/name prefixes/accessors/matching, leading-dot
  protobuf type names, JSON parse for custom prefixes, default prefix
  canonicalization, and type mismatch errors.
- `examples/generated_types.zig` covers embedded generated descriptors,
  message/enum/service/method descriptor lookups, generated↔dynamic bridges,
  conformant JSON/TextFormat parsers, `adoptOwned`, `clear`, and `mergeFrom`
  deep-copy ownership.
- `tools/smoke_cli.py` covers the `pbz encode` / `decode` / `convert` /
  `describe` CLI round-trip in `zig build check`.
- `src/pbz_conformance.zig`, `tools/smoke_conformance.py`,
  `tools/fetch_conformance_runner.sh`, and `tools/run_conformance.sh` provide a
  conformance-test-runner-compatible subprocess executable, descriptor-set
  smoke test, reproducible fetch/build path for the upstream runner, and a
  passing upstream conformance run. The latest local rerun with protobuf v36.2
  via `tools/run_conformance.sh` reported Binary/JSON `2817 successes, 0
  skipped, 0 expected failures, 0 unexpected failures` and TextFormat `445
  successes, 0 skipped, 0 expected failures, 0 unexpected failures`.
- `src/dynamic.zig` and `src/wire.zig` tests cover dynamic decode recursion
  limits for nested length-delimited messages, maps, MessageSet payloads, and
  groups.
- `zig build test` runs unit tests across parser, descriptor, dynamic,
  generated-code helpers, JSON, TextFormat, registry, WKT, codegen, and
  conformance helpers.

## 0.1.1 focused performance checks

These checks used Zig 0.16.0 ReleaseFast on macOS arm64.

| Workload | Baseline allocations | 0.1.1 allocations | Baseline requested bytes | 0.1.1 requested bytes |
|---|---:|---:|---:|---:|
| Parse a valid Edition 2026 enum with 1,700 values | 2,896,835 | 5,138 | 195,270,960 | 2,161,899 |
| Generated JSON round-trip with two nested `Any` values | 77 | 57 | 53,059 | 52,531 |

The counters include parser results and temporary storage. Requested bytes
measure cumulative allocation volume. The `Any` row includes the call-local
descriptor setup. A prepared context moves that setup outside the round-trip.

The six fixture rows in `bench/json_probe.zig` were interleaved across the
baseline, the initial format context implementation, and the selected variant
that passes only a boolean into JSON field parsing for schemas without
`Any`. Across the six orders, the selected variant's medians ranged from
0.5% faster to 1.3% slower than the baseline. The initial implementation's
ScalarMix median was 6.4% slower in that run. The Linux cross-language matrix
above records the earlier full comparative run.

## Remaining non-goals / open audit items

The [2026-12-22 scale audit](results/2026-12-22-macos-arm64-audit.md) measures
format graphs up to 256 imported files and dynamic messages up to 1,024 fields.
It records 12.55x faster graph preparation and 6.39x faster wide decoding
against v0.1.1, with lower retained descriptor arena capacity. These are local
same-runtime comparisons.

These are not current full-gate blockers, but they should be revisited before
claiming broad superiority beyond the covered workloads:

- The full Protobuf conformance test suite is not vendored here; use
  `tools/run_conformance.sh` to fetch/build and run the upstream runner. Both
  the dynamic path and the generated path are passing gates with zero skips and
  zero unexpected failures.
- The comparison matrix is intentionally broad but not infinite: additional
  workloads such as remaining well-known-type edge cases may deserve separate
  rows.
- The local pbz benchmark includes unknown-field stress decode and
  count-by-number rows. The C++ `UnknownFieldSet` count-by-number row is parsed
  into the fail-on-loss matrix against pbz's compact run sidecar; pbz now also
  exposes decoded scalar/bytes/group payload accessors for preserved raw unknown
  fields, while still retaining exact raw-field bytes.
- `decodeKnownReuse` is a trusted same-schema hot path and intentionally rejects
  unknown fields instead of preserving them. Use `decode` / `decodeReuse` when
  unknown-field preservation is required.
- `jsonParseValue` / `jsonParseValueWithOptions` accept a `pbz.json.Value` tree
  and borrow string slices from its backing text. Callers must keep both the
  text and the provided arena alive; `jsonParse` remains the owning text entry
  point and copies the input into its own arena.
- Generated `Any` JSON, conformant JSON and TextFormat use a registry of
  embedded descriptors and their transitive imports. Pass a context from
  `initFormatContext` to reuse the registry across calls. Standalone `pbz.Any`
  WKT rows measure the runtime helper, so they do not measure generated
  registry setup.
- Benchmark results are hardware- and compiler-sensitive; keep using
  `--fail-on-loss` on the same machine before making performance claims.
- The default parser and loader keep custom options as uninterpreted values, so
  a file that uses an option/feature extension without importing its definition
  is accepted even though protoc rejects it. `LoadOptions.validate_custom_options`
  provides protoc-parity validation as an opt-in mode; the default stays
  permissive because pbz deliberately preserves uninterpreted options for
  tooling use.
- `FileDescriptorSet` decoding preserves raw custom option/feature payloads,
  default-value text, and nested-type ordering; re-encoded sets match protoc's
  decoded text after removing only empty `options {}`/`features {}` blocks,
  which are semantically empty.
