# Qualification ledger

2026-12-24, FHC2.

| Step | Evidence |
|---|---|
| 00A/00B | Repository cloned; GOGIT-LITE registration verified |
| 02A | Hardware and software inventory PASS |
| 03B | Native SM120a compilation PASS |
| 03C-02 | Isolated liburing/PCRE2 linking PASS; dpkg status unchanged |
| 04A | Pinned upstream configuration and Ninja dry run PASS |
| 04B | Native build PASS, 73 s |
| 04C-01 | CPU-only suite: 38 PASS, 0 FAIL |
| 04D | CUDA kernel execution PASS, compute capability 12.0 |
| 05B | Both downloads complete; local metadata and 41-file SHA-256 manifest PASS |
| 06A | Full suite: 200 PASS, 0 FAIL, 32 s; llama.cpp restoration PASS |
| 06B | First inference exit 0, total 14 s; restoration and HTTP health PASS |
| 06C | DFlash2 confirmed; output truncated, functional qualification pending |

| 06D-01 | Git sync, model and executable integrity, llama.cpp health PASS |
| 06D-02 | Extended inference exit 0, 2048 tokens, 26 s total; restoration and HTTP health PASS |
| 06D-03 | Raw log reviewed: DFlash2 ON, French response incomplete, technical accuracy partial; API reasoning separation untested |

| 06D-04 | Controlled inference exit 0; 1944 tokens; restoration and HTTP health PASS |
| 06D-05 | Log integrity PASS; six French sections and final marker present; functional PASS for sample, technical accuracy PARTIAL |
| 06D-06A | Five documentation files backed up and SHA-256 verified by operator |

| 07A-01/02 | CLI/cache and native benchmark source qualification PASS |
| 07A-03A | Native benchmark CPU self-tests PASS |
| 07A-04 | Eight ABBA runs exit 0; production restoration PASS |
| 07A-05 | JSON and backup integrity PASS; 16384 generated tokens |
| 07A-06A | Five documentation files backed up and SHA-256 verified |

## Controlled DFlash2 ABBA benchmark (07A, 2026-12-25)

Eight successful runs (A/B/B/A/A/B/B/A), A=OFF, B=ON. Same binary, model, 107 prompt tokens, 2048 generated tokens per run, context 16384, KV INT8, seed 42, temperature 0, effort low. Native bench_ab.py, no profiling, frozen expert profile copied per run, persistent prefix cache disabled.

| Metric | OFF | ON |
|---|---:|---:|
| Median decode (tok/s) | 58.68 | 119.765 |
| Aggregate decode (tok/s) | 58.81 | 118.32 |
| Decode range (tok/s) | 58.43-59.47 | 108.66-126.57 |
| Total decode time (s) | 139.297 | 69.238 |
| Median prefill (ms) | 590 | 610 |
| Generated tokens | 8192 | 8192 |

Native paired percentage statistic: +102.74%; aggregate decode time reduction 50.29%. DFlash2: 4179 rounds, 4006 accepted / 9941 drafted tokens (40.30%), 1.959 output tokens/round, 16.568 ms/round. Acceptance ranged 34.2-45.1%. Production restoration and HTTP health PASS. Performance qualification PASS for this workload; scientific qualification PARTIAL. Output equivalence, strict determinism, energy, A/A noise and multi-prompt generalization untested. OS cache not purged; temperature and power sampled before/after, not continuously. No universal speedup claim.

Controlled log SHA-256: aaa29166f6f9c16832b389fbdd58649c26f2bac62b3e3a2ed9509f58dc1b18ac.
The original marker detector falsely failed because telemetry immediately follows FIN_QUALIFICATION on the same line. Future detection must inspect the final-answer segment after the reasoning delimiter and before the telemetry prefix, not require a standalone raw-log line. Detector implementation remains untested. Technical reservations include obsolete fault handler naming, NUMA ACPI tables, folio size, folded page tables, OOM victim selection and memory.reclaim semantics. Word limit not verified; API reasoning separation untested. No engine defect established.

Extended log SHA-256: 4e37c1c35efccc84cc90ad2fe6e185a486e516e5680ce3d0adc9d59927a26cb9.
The output stopped before the swap section. Errors include the four-level x86-64 page-table hierarchy, obsolete nopage callback, inverted NUMA/zone relationship, and inaccurate reverse mapping and XArray descriptions. These are output observations, not proof of an engine defect. No raw log published.

Binary SHA-256:
- extensa: 91720f8746de693c80e9fc90ac7582cec2583e552c913966850d29ecbe843e37
- extensa-test: feb8cddf2aff3fefea6fee38338f96cde2b82bfa95da4eca4ffe395bd26a1c28

Model manifest SHA-256: f5cd375fd108558bdde960ca2b00ce78bdfcb2de15b615d94d643aab94693f14.
First inference log SHA-256: d3376193e047c65e597a846f7d31afd65c21498e394f1f4db67bdc31bd3ffe48.

Evidence: Git history of reports/terminal/latest.txt and operator-provided 06C terminal output. Raw logs remain local. Historical hashes identify original artifacts, not future builds.

**THE KUZ NETWORK**

BUILD LOCAL. KEEP CONTROL. OWN THE STACK.

https://github.com/Kusanagi8200
