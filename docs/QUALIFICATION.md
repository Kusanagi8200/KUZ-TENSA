# Qualification ledger

<!-- KUZ-TENSA-07C-FINAL-START -->

## STEP 07C - Final operational qualification through 128K

| Qualification item | Status |
|---|---|
| Native tokenizer reproducibility | PASS |
| Exact token corpus construction | PASS |
| CPU supervisor qualification | PASS |
| Exclusive launcher qualification, 19/19 | PASS |
| Targeted 128K launcher qualification | PASS |
| Real 16K inference | PASS |
| Real 32K inference | PASS |
| Real 64K inference | PASS |
| Real 128K inference | PASS |
| Runtime INT8 confirmation | PASS |
| Runtime DFlash2 confirmation | PASS |
| Contextual marker recovery, 15/15 | PASS |
| 128K telemetry integrity | PASS |
| Temporary systemd unit cleanup | PASS |
| GPU resource release | PASS |
| Semantic accuracy | PARTIAL |
| Statistical reproducibility | NOT QUALIFIED |
| Explicit host KV spill | NOT DEMONSTRATED |
| NVMe KV spill | NOT TESTED |
| Contexts beyond 128K | NOT TESTED |

### Safety policy

- GPU start temperature at most 60 C.
- GPU start memory usage at most 600 MiB.
- Runtime thermal abort at 80 C.
- Minimum available RAM: 4096 MiB.
- Minimum free storage: 50 GiB.
- Abort on telemetry acquisition failure.
- No automatic production service reactivation.
- No automatic context extension.

### Scientific limitations

- One execution per corpus.
- Synthetic corpora have limited lexical diversity.
- Marker recovery does not establish semantic accuracy.
- Marker positions are approximate.
- All runs reached the 512-token generation limit.
- Host KV spill was not directly demonstrated.
- NVMe KV spill was disabled.
- Global memory telemetry does not establish KV placement.
- Continuous power, PCIe traffic and NVMe I/O were not measured.
- Contexts beyond 128K remain untested and unauthorized.

Operational qualification: PASS.
Scientific qualification: PARTIAL.

<!-- KUZ-TENSA-07C-FINAL-END -->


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

| 07A-06C | Documentation synchronized, final receipt PASS |
| 07B-01/02 | KV preflight and isolated NumPy 2.5.5 qualification PASS |
| 07B-03/04 | Eight ABBA runs and telemetry integrity PASS |
| 07B-05A/B/C | KLD preflight, exports and source review PASS; numerical gate FAIL |
| 07B-06A | Five documentation files backed up and SHA-256 verified |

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

## KV INT8/INT4 qualification (07B, 2026-12-25)

ABBAABBA, four runs per requested KV mode, DFlash2 ON, same binary/model/prompt (107 tokens), 2048 generated tokens/run, context 16384, seed 42, temperature 0, effort low, frozen expert profile, persistent prefix cache disabled. All eight runs exit 0.

| Metric | INT8 | INT4 |
|---|---:|---:|
| Median decode (tok/s) | 115.97 | 115.78 |
| Aggregate decode (tok/s) | 118.18 | 120.93 |
| Decode range (tok/s) | 114.46-127.16 | 111.60-146.27 |
| Total decode time (s) | 69.320 | 67.741 |
| Median prefill (ms) | 610 | 610 |
| Median expert cache hit (%) | 92.6 | 93.1 |

Native paired median percentage -1.12%; aggregate throughput +2.33%. No systematic INT4 speed advantage established. Peak 146.27 tok/s is a single observation (55.3% speculative acceptance, 2.66 tokens/round), not nominal throughput. Global GPU telemetry (521 samples, 500 ms interval): peak used VRAM 7646 MiB, minimum free 61 MiB, peak temperature 61 C, peak power 50.38 W, PCIe Gen4 x4 maximum. No per-mode VRAM attribution. Theoretical KV page size 10.63 vs 5.94 MiB per 1024 tokens (44.12% reduction); not measured global VRAM savings.

KLD level 1: same prompt file, DFlash2 absent, INT8 comparative reference (not full-precision ground truth), INT4 candidate, 85 rows each, vocabulary 248320, FP32, zero nonfinite values, matching dimensions. Expected 107 rows from generate was not met; chat formatting difference is plausible but not proven. Source confirms KV flag propagation to engine init; runtime KV markers absent, kernel-level activation not directly instrumented.

| Metric | Observed | Predeclared gate | Result |
|---|---:|---:|---|
| Mean KL | 0.030781454 | <=0.025 | FAIL |
| P95 KL | 0.104531391 | <=0.100 | FAIL |
| Max KL | 0.514239448 | <=0.500 | FAIL |
| Top-1 agreement (%) | 94.117647 | >=90 | PASS |
| Gold top-1 in candidate top-5 (%) | 100 | >=98 | PASS |

Native eval_kld.py exit 1, reported limit 0.025. Export and calculation PASS; numerical gate FAIL on this sample, scientific qualification PARTIAL. Keep INT8 + DFlash2 ON, context 16384 as experimental reference. KLD level 2 deferred by operator; no general rejection of INT4 for long contexts. Production restoration and HTTP health PASS. No training, V87 or integration authorized.

Evidence: benchmark JSON SHA-256 28596afb3db6db4f6266e54ee54bac06c2751c3efb11a2284c95d55ca8399516; GPU CSV SHA-256 9278ee6b73c7a457f8599a288dade9362de8751549d798006e93d009f1bd01c7; KLD result SHA-256 611fab33e029f4331bb0f95e8b7662687359912b18cec8dc08f999084acbab5e; per-row KLD SHA-256 9c2ce3fcafd01c9844b048801b85ec1ec89f2201ab6b6222b1cd3d9f49ccc4d7. GOGIT receipts 07B-04 (15:01:17Z), 07B-05B (15:10:52Z), 07B-05C (15:13:11Z). Raw artifacts remain local.

## Context qualification (07C, 2026-12-25)

### Safety and operational qualification

| Control | Result |
|---|---|
| Native tokenizer reproducibility | PASS |
| Exact token corpus verification | 5/5 PASS |
| Safety policy simulation | 13/13 PASS |
| Process supervisor tests | 11/11 PASS |
| Temporary systemd restoration tests | 4/4 PASS |
| Output capture tests | 3/3 PASS |
| Final launcher safety tests | 10/10 PASS |
| Real production restoration, 07C-03 | PASS |
| Experimental unit cleanup | PASS |

Preflight GPU temperature limit: 60 C.
Preflight GPU used memory limit: 600 MiB after production stop.
Runtime GPU abort threshold: 80 C.
Minimum available RAM: 4096 MiB.
Minimum free storage: 50 GiB.
Nominal telemetry interval: 500 ms.
Telemetry failure policy: ABORT.

Systemd control-group containment, external restoration, atomic
restoration marker and session locking are implemented. Recovery
after a complete machine failure is not qualified.

Production restoration passed for this real session; this does not
establish recovery under every possible failure condition.

### 16K execution results

| Metric | Corpus A | Corpus B |
|---|---:|---:|
| Configured context | 16384 | 16384 |
| Input tokens | 4096 | 15360 |
| Initial context occupancy | 25% | 93.75% |
| Maximum new tokens | 512 | 512 |
| Peak GPU used memory (MiB) | 7646 | 7646 |
| Mean GPU used memory (MiB) | 4795.38 | 4876.94 |
| Minimum available RAM (MiB) | 10261.48 | 10034.78 |
| Peak GPU temperature (C) | 48 | 52 |
| Telemetry samples | 32 | 36 |
| Markers present in stdout | 3/3 | 3/3 |
| Execution | PASS | PASS |

Execution qualification PASS for both samples. Semantic qualification
remains pending: stdout marker presence does not establish final-answer
retrieval accuracy. Prefill and decode metrics require separate log
extraction. GPU memory measurements are global device measurements.
No measured NVMe KV spill or general long-context performance claim.

### Evidence and reproducibility

GOGIT receipt: KUZ-TENSA-07C-03-BENCHMARK-16K,
2026-12-25T16:16:09Z.

Session:
`/opt/KUZ-TENSA/logs/07C-03-20261225T161527Z-mVptcq`

Qualified launcher:
`/opt/KUZ-TENSA/logs/20261225T161036Z-07C-02K-M0kkb0`

Corpus directory:
`/opt/KUZ-TENSA/logs/20261225T154759Z-07C-02C-02-Y2i0Ry`

Session SHA256SUMS digest:
`95e521b05c9b1c8ef2bd03d4908f638cfec1e98091275c1dcce10bf85d25177e`

Corpus manifest SHA-256:
`8e9727bdb1756499ee3ddef929540170d9feae4736f412efc9df8f116416e2d3`

Raw outputs, telemetry and systemd journals remain local.
No training, V87 launch or production integration is authorized.

<!-- KUZ-TENSA-07D-FINAL-START -->

## Native API and KV telemetry - STEP 07D

Operational status: CLOSED WITH RESERVATIONS.
Scientific qualification: PARTIAL.

Extensa native HTTP API was qualified at 16K and 128K
on the NVIDIA RTX 5060 Laptop GPU (8151 MiB VRAM).

- Loopback endpoint: 127.0.0.1:8087.
- Health, model discovery, metrics and chat completions: PASS.
- Reference KV mode: INT8.
- DFlash2: enabled and operational.
- Temporary systemd supervision and controlled shutdown: PASS.
- Engine source and binary integrity: PASS.
- No permanent API service installed.

The 128K API workload processed exactly 130048 prompt
tokens and generated 512 completion tokens.
All three contextual markers were recovered.
Native token counting matched the reference CLI corpus.

### Memory instrumentation and limitations

Native KV page granularity: 1024 tokens.
128K workload: 128 expected pages.
Reported VRAM page capacity: 46.
Reported KV spill counter: 82.
Radix unique pages: 128.
Radix unique RAM accounting: 1437.81 MiB.

The arithmetic 46 + 82 = 128 is consistent with the
observed context. Capacity and cache accounting are not
direct measurements of physical memory placement.

Active expert slots decreased from 3274 to 2935
(-339 slots, -10.3543 percent).

Of 147 native telemetry samples, 142 reported position
zero. No intermediate prefill position was observed.
The first nonzero sample reported position 130069 and
82 spill pages at 142.20 seconds.

This is the first observed publication of the state,
not the actual onset of spill.

The API remained responsive during the workload.
Prefill counter granularity remains unqualified.
Internal tokens_processed is not equivalent to API usage.

Source evidence was collected dynamically across 101 files
and seven symbol groups. Full counter semantics remain
partially qualified.

NVMe KV spill and disk prefix cache were disabled.
Physical KV placement and NVMe migration are not directly
demonstrated. No intentional NVMe saturation was performed.

Three recovered markers do not constitute full semantic
or factual qualification.

<!-- KUZ-TENSA-07D-FINAL-END -->

**THE KUZ NETWORK**

BUILD LOCAL. KEEP CONTROL. OWN THE STACK.

https://github.com/Kusanagi8200
