# Benchmark protocol

<!-- KUZ-TENSA-07C-FINAL-START -->

## STEP 07C - Consolidated context scaling through 128K

Date: 2026-12-25.

Extensa v0.8.2, Qwen4-35B-A3B-NVFP4,
RTX 5060 Laptop GPU, 8151 MiB VRAM, 32 GB RAM.

Controlled parameters:

- INT8 main KV cache and DFlash2 enabled.
- Seed 42, temperature 0, reasoning effort low.
- Maximum generation length: 512 tokens.
- Frozen expert routing profile.
- Native pretokenized input.
- Persistent prefix cache disabled.
- NVMe KV spill disabled.
- Telemetry target interval: 500 ms.

The 16K runs temporarily stopped and restored llama.cpp.
The 32K, 64K and 128K runs used GPU-exclusive mode.

### Measured results

| Metric | A | B | C | D | E |
|---|---:|---:|---:|---:|---:|
| Configured context | 16384 | 16384 | 32768 | 65536 | 131072 |
| Actual input tokens | 4096 | 15360 | 31744 | 64512 | 130048 |
| Generated tokens | 512 | 512 | 512 | 512 | 512 |
| Prefill tokens/s | 1998.1 | 3644.8 | 3706.3 | 2277.6 | 947.0 |
| Decode tokens/s | 125.28 | 127.79 | 118.63 | 105.10 | 91.19 |
| Prefill seconds | 2.05 | 4.21 | 8.56 | 28.32 | 137.33 |
| Decode seconds | 4.087 | 4.006 | 4.316 | 4.872 | 5.615 |
| Peak VRAM MiB | 7646 | 7646 | 7646 | 7648 | 7648 |
| Mean VRAM MiB | 4795.38 | 4876.94 | 5433.95 | 6392.95 | 7286.91 |
| Minimum available RAM MiB | 10261.48 | 10034.78 | 10136.59 | 10134.54 | 10130.67 |
| Peak GPU temperature C | 48 | 52 | 51 | 54 | 58 |
| DFlash2 acceptance percent | 53.9 | 57.2 | 55.7 | 58.2 | 57.4 |
| Final answer markers | 3/3 | 3/3 | 3/3 | 3/3 | 3/3 |
| Operational result | PASS | PASS | PASS | PASS | PASS |

### Scaling analysis

Total actual input: 245760 tokens.
Total generated output: 2560 tokens.

Between 64K and 128K:

- Input volume increased by 101.5873 percent.
- Prefill duration increased by 384.9223 percent.
- Prefill throughput decreased by 58.4211 percent.
- Decode throughput decreased by 13.2350 percent.
- Peak VRAM remained unchanged.
- Mean VRAM increased by 13.9835 percent.
- Minimum available RAM decreased by 0.0382 percent.

Both runs reported 3274 of 10240 expert cache slots.
Dense loading remained at 1.21 seconds.
DFlash2 occupied 153.2 MiB in both runs.

The 128K run completed with 279 telemetry samples.
All sampled safety thresholds passed.
GPU memory returned to 2 MiB after execution.

Prefill is the dominant measured inference duration at 128K.
Its underlying scaling mechanism remains unqualified.

No explicit host KV spill diagnostic was captured.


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


First run: 46 prompt tokens, context 16384, temperature 0, effort low, max 512 tokens, KV INT8, DFlash2 enabled. Prefill 146.4 tok/s; decode 116.55 tok/s (512 tokens / 4.393 s). DFlash2: 234 rounds, 2.18 tokens/round, 277/575 draft tokens accepted (48.2%). Dense load 1.21 s; experts 6.88 s; draft 0.19 s. Total elapsed 14 s.

Extended run: same prompt (46 tokens), context 16384, temperature 0, effort low, KV INT8, DFlash2 ON, max 2048. Prefill 317.0 tok/s (0.15 s, cache hit 74.8%); decode 134.63 tok/s (2048 / 15.212 s, hit 89.9%). Warm expert slots 3274/10240, warm load 0.82 s. Dense 1.20 s, experts 7.28 s, draft 0.20 s (153.2 MiB). PCIe Gen4 x4. DFlash2 906 rounds, 2.26 tokens/round, 1140/2426 accepted (47.0%). Per round: draft 1.23 ms, target forward 14.16 ms, accept 1.26 ms, total 16.67 ms, reported miss_cpu 4.04 ms. Counters may overlap; do not sum them independently. Total wall time 26 s. Decode gain 15.51% is observational, not attributable to token budget alone because cache conditions differ. Both responses truncated. At that historical checkpoint no controlled A/B benchmark had been run.

Historical llama.cpp Qwen3.5 9B Q4_K_M decode: 40.2677 tok/s. Observed ratio 2.89x is descriptive only: different models, prompts and runtimes. No causal speedup claim.

Controlled response 06D-04/05 (2026-12-25): 182 prompt tokens, max 4096, context 16384, temperature 0, effort low, KV INT8, DFlash2 ON. Prefill 204.2 tok/s (0.89 s, hit 69.2%); decode 1944 tokens in 14.622 s (132.95 tok/s, hit 91.5%). Warm slots 3274/10240. DFlash2 882 rounds, 2.20 tokens/round, 1062/2269 accepted (46.8%). Per round: draft 1.27 ms, target forward 13.92 ms, verify 15.21 ms, accept 1.28 ms, total 16.50 ms, miss_cpu 3.51 ms. Counters overlap. Wall time 25 s. Different prompt prevents causal comparison with earlier runs.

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

Native bench_ab.py and bench_suite.py CPU self-tests PASS. JSON SHA-256: 387544b801387db57dc21f30232e08f7fc060e1e61de4ea5de4ee8851a5e88fa. Next: 07C context qualification after 07B documentation synchronization. No new inference authorized by this document.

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

### Controlled context protocol

| Corpus | Context | Input tokens | Status |
|---|---:|---:|---|
| A | 16384 | 4096 | Execution PASS |
| B | 16384 | 15360 | Execution PASS |
| C | 32768 | 31744 | Prepared |
| D | 65536 | 64512 | Prepared |
| E | 131072 | 130048 | Not authorized |

Native Extensa tokenization, exact pretokenized input, seed 42,
temperature 0, effort low, KV INT8, DFlash2 ON, maximum 512 new
tokens, frozen expert profile and persistent prefix cache disabled.

Five reproducible synthetic corpora contain 245760 input tokens in
total. Three retrieval markers are placed near 10%, 50% and 90%
of each corpus. Positions are approximate; each corpus contains
only 160 distinct token IDs, limiting workload diversity.

No intentional NVMe spill is authorized. Contexts above 16K require
separate operator authorization.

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

### Native API benchmark results

| Metric | 16K API | 128K API |
|---|---:|---:|
| Configured context | 16384 | 131072 |
| Prompt tokens | 33 | 130048 |
| Completion tokens | 97 | 512 |
| Total API tokens | 130 | 130560 |
| Peak VRAM (MiB) | 7646 | 7648 |
| Peak GPU temperature (C) | 46 | 58 |
| Minimum available RAM (MiB) | 10077.34 | 8843.44 |
| DFlash2 acceptance (%) | 60.3960 | 59.4096 |
| DFlash2 tokens per round | 2.694 | 2.713 |
| Expert cache hit rate (%) | 69.40 | 12.62 |
| Decode expert hit rate (%) | 76.09 | 79.31 |
| KV VRAM capacity (pages) | 16 | 46 |
| KV spill counter (pages) | 0 | 82 |
| Final GPU allocation (MiB) | 2 | 2 |

128K HTTP request duration: 147.1707 seconds.
Native telemetry: 147/147 valid samples.
External telemetry: 286 samples.
Contextual markers: 3/3.

The HTTP duration is not a standalone prefill or decode
measurement. The workloads are not a controlled throughput
comparison between context sizes.

### Evidence and traceability

- 07D-03G: native API 16K runtime qualification PASS.
- 07D-04A: native metrics analysis PASS.
- 07D-04B: 128K API launcher preparation PASS.
- 07D-04C: native API 128K workload PASS.
- 07D-04D: KV timeline analysis PASS.
- 07D-04E: source/runtime arithmetic correlation PASS.
- 07D-04F-R2: dynamic source evidence extraction PASS.

Earlier 07D-04F and R1 extraction failures were caused
by qualification script assumptions, not engine failures.

Latest evidence receipt: 2026-12-25 17:48:05 UTC.
Raw source excerpts remain local.

<!-- KUZ-TENSA-07D-FINAL-END -->

<!-- KUZ-TENSA-PRODUCTION-PEAK-001-START -->

### Production API throughput - 2026-12-26

STEP_ID: `EXTENSA-PRODUCTION-PEAK-001`. Operator-supplied FHC2 terminal result, 2026-12-26. Extensa production service with Qwen4-35B-A3B-NVFP4, DFlash2, reference INT8 KV and configured context capacity 16384; RTX 5060 Laptop 8 GB VRAM, Intel Core i9-13900H, 32 GB RAM. The experiment did not change service parameters.

The loopback OpenAI-compatible SSE API received one request at a time. Temperature 0; thinking disabled. The warmup and peak prompts requested a repeated four-word sequence, while the natural prompt requested long technical prose about Linux, networking, storage and local AI. Warmup: 128-token cap; peaks: 1536; natural: 1024. All four requests ended at their token caps, and each native request counter advanced by one.

| Run | Completion tokens | Total seconds | TTFT ms | Effective API tok/s | SSE decode estimate tok/s | DFlash2 acceptance % |
|---|---:|---:|---:|---:|---:|---:|
| Warmup (excluded from peak summary) | 128 | 0.79 | 264.01 | 162.38 | 242.29 | 97.98 |
| Peak 1 | 1536 | 5.77 | 28.00 | 266.17 | 267.30 | 99.83 |
| Peak 2 | 1536 | 5.78 | 34.08 | 265.80 | 267.20 | 99.83 |
| Natural text | 1024 | 8.72 | 210.65 | 117.46 | 120.25 | 50.72 |

- Maximum effective API throughput: **266.17 tok/s**; synthetic replicate mean 265.99 tok/s (computed from rounded rates).
- Maximum SSE decode estimate: **267.30 tok/s**.
- Native decode rate: N/A (no native timing supplied by API).
- Valid measured samples: 3 (warmup excluded).
- DFlash2 acceptance: computed from accepted/drafted native counter deltas for each request.
- Effective throughput: API-reported completion tokens divided by full request wall time. SSE estimate uses the first and last generated fragments; chunk boundaries need not correspond to individual tokens.
- Cache state: one warmup, followed by two identical synthetic prompts. No cache purge or independent A/B control. Synthetic 99.83% draft acceptance is deliberately atypical and does not establish a general generation speed.
- Natural text was a single run without quality or reasoning evaluation. Workloads, cache states, output lengths and tokenizers must be matched for causal or cross-model comparisons. Native log-based decode measurements and this API-effective metric are distinct.
- Service PID unchanged; STEP_STATUS=PASS; TRAINING_STARTED=0; V87_STARTED=0. No deployment, restart or BLIND access was performed.

<!-- KUZ-TENSA-PRODUCTION-PEAK-001-END -->

<!-- KUZ-TENSA-COGNITIVE-BENCHMARK-START -->

## COGNITIVE QUALIFICATION - 2026-12-26

The separate [cognitive qualification report](COGNITIVE-BENCHMARKS.md) records the local 001 and 002 sequential API tests, preliminary cross-model exercise 003, and 004 seven-candidate web-interface campaign. Local 004: 20/24 (83.3%), manual scoring. The local 002 effective aggregate API throughput was 170.46 tok/s (4,834 reported completion tokens in 28.359 s summed request time); this is not a native decode measurement and is not directly comparable with the production peak workload or the external web responses. No comparable external web timing or 004 local token timing is available.

<!-- KUZ-TENSA-COGNITIVE-BENCHMARK-END -->

**THE KUZ NETWORK**

BUILD LOCAL. KEEP CONTROL. OWN THE STACK.

https://github.com/Kusanagi8200
