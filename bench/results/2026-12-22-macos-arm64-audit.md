# Format graph and dynamic message scale audit

Measured on macOS arm64 with Zig 0.16.0 ReleaseFast and libc malloc.
The baseline is v0.1.1 (`3ae2079`); the comparison uses the audit fixes.
Both binaries compile the same `bench/scale_probe.zig` fixtures.

The binary order was baseline, optimized, optimized, baseline, repeated twice.
Each probe reports the median of seven samples; the table takes the median
across the four reports per binary. The machine was shared, so these timings
are local regression evidence rather than a cross-language performance claim.

## Preparing an imported descriptor graph

Each imported file contains one message with one int32 field. The root imports
every file. Fixture construction is outside the measured interval.

| Imports | Baseline prepare us | Optimized prepare us | Speedup | Baseline arena bytes | Optimized arena bytes |
|---:|---:|---:|---:|---:|---:|
| 32 | 61.0 | 28.0 | 2.18x | 308,056 | 176,356 |
| 64 | 207.5 | 58.0 | 3.58x | 808,576 | 510,888 |
| 128 | 790.0 | 118.5 | 6.67x | 3,181,554 | 807,626 |
| 256 | 3,301.5 | 263.0 | 12.55x | 10,842,512 | 1,864,880 |

Arena bytes are retained capacity after preparation. Validation scratch
allocations use the caller allocator and are freed before that measurement.
The optimized graph prepares its symbol lookup tables within the interval.

## Decoding a wide dynamic message

Each message has independent int32 fields, all set to seven on the wire. Each
sample measures 100 decodes into the same message after ten warmup decodes.

| Fields | Wire bytes | Baseline ns/op | Optimized ns/op | Speedup |
|---:|---:|---:|---:|---:|
| 128 | 369 | 8,295.0 | 5,440.5 | 1.52x |
| 256 | 753 | 25,743.0 | 11,150.0 | 2.31x |
| 512 | 1,521 | 86,540.5 | 23,419.5 | 3.70x |
| 1,024 | 3,057 | 305,143.5 | 47,768.5 | 6.39x |

Descriptor and present-field indexes replace per-field scans on wide messages.
The probe also checks decoded field counts and values.

Run the current probe with `zig build scale-probe`. To compare revisions,
compile that same probe against each revision's runtime, then interleave the
two binaries as above.
