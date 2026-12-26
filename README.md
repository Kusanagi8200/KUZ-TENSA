#### **`KUZ-TENSA`**

[![GITHUB](https://img.shields.io/badge/GITHUB-555555?style=flat-square&logo=github&logoColor=white)](https://github.com/Kusanagi8200/KUZ-TENSA)&#8202;![KUZ-TENSA](https://img.shields.io/badge/KUZ--TENSA-FFFFFF?style=flat-square)&#8202;![LOCAL AI](https://img.shields.io/badge/LOCAL%20AI-555555?style=flat-square)&#8202;![MOE INFERENCE](https://img.shields.io/badge/MOE%20INFERENCE-555555?style=flat-square)&#8202;![QWEN4-35B-A3B NVFP4](https://img.shields.io/badge/QWEN4--35B--A3B%20NVFP4-555555?style=flat-square)&#8202;![EXTENSA ENGINE](https://img.shields.io/badge/ENGINE-EXTENSA-555555?style=flat-square)&#8202;![CUDA](https://img.shields.io/badge/CUDA-555555?style=flat-square)&#8202;![RESEARCH](https://img.shields.io/badge/RESEARCH-555555?style=flat-square)&#8202;![STATUS](https://img.shields.io/badge/STATUS-EXPERIMENTAL-555555?style=flat-square)


---

#### **`BUILD LOCAL. KEEP CONTROL. OWN THE STACK.`**

KUZ-TENSA is the shared local inference engine of THE KUZ NETWORK, powered by Extensa v0.8.2 and Qwen4-35B-A3B NVFP4. It combines mixture-of-experts execution, DFlash2 speculative decoding, INT8 KV cache and GPU expert caching on an NVIDIA GeForce RTX 5060 Laptop GPU with 8 GB VRAM and 32 GB system RAM.

The engine provides an OpenAI-compatible API with REST, streaming and tool calling for the KUZAI ecosystem. The deployed context capacity is 16,384 tokens, with up to 131,072 tokens experimentally qualified. Performance, resource efficiency and reproducible inference qualification remain core development objectives.

<p align="center">
  <img src="KUZ-TENSA.jpeg" alt="KUZ-TENSA - Extensa v0.8.2 and Qwen4-35B-A3B local inference" width="100%">
</p>


---

#### **`TABLE OF CONTENTS`**

Select a section to expand or collapse its contents. All sections are closed by default.

<details>
<summary><strong><code>LATEST VALIDATED CONTEXT CAPACITY (2026-12-25)</code></strong></summary>

<!-- KUZ-TENSA-07C-FINAL-START -->


---

#### **`LATEST VALIDATED CONTEXT CAPACITY (2026-12-25)`**

KUZ-TENSA completed controlled inference tests at 16K, 32K,
64K and 128K configured context sizes on an NVIDIA GeForce
RTX 5060 Laptop GPU with 8151 MiB physical VRAM.

Runtime: Extensa v0.8.2.
Model: Qwen4-35B-A3B-NVFP4.
Main KV cache: INT8.
Speculative decoding: DFlash2.

| Metric | 128K result |
|---|---:|
| Configured context | 131072 |
| Actual input tokens | 130048 |
| Generated tokens | 512 |
| Prefill tokens/s | 947.0 |
| Decode tokens/s | 91.19 |
| Prefill seconds | 137.33 |
| Peak VRAM MiB | 7648 |
| Peak GPU temperature C | 58 |
| Minimum available RAM MiB | 10130.67 |
| Final answer markers | 3/3 |

Five context benchmarks completed successfully.
Total actual input: 245760 tokens.
All fifteen requested contextual markers were recovered.

The GPU-exclusive experimental policy remains active.
The llama.cpp service is stopped and disabled.
No permanent Extensa service has been installed.

Operational qualification: PASS.
Scientific qualification: PARTIAL.

See docs/BENCHMARKS.md and docs/QUALIFICATION.md.

<!-- KUZ-TENSA-07C-FINAL-END -->



</details>

<details>
<summary><strong><code>FIRST VALIDATED RESULTS (2026-12-24)</code></strong></summary>

---

#### **`FIRST VALIDATED RESULTS (2026-12-24)`**

Qwen4-35B-A3B NVFP4 with DFlash2 on an RTX 5060 Laptop GPU (8151 MiB), 32 GB system RAM and NVMe storage.

| Metric | Observed |
|---|---:|
| CPU-only tests | 38 PASS |
| Full upstream test suite | 200 PASS |
| Prefill | 146.4 tok/s |
| Decode | 116.55 tok/s |
| Generated tokens | 512 |
| Decode duration | 4.393 s |
| DFlash2 acceptance | 48.2% |
| Expert cache hit during decode | 81.7% |

The first response was truncated by its token budget, including reasoning tokens. Functional response quality and reproducible benchmark performance remain unqualified. The 140-150 tok/s decode target was not reached in this first run. Existing llama.cpp service was restored and its health endpoint passed.



</details>

<details>
<summary><strong><code>EXTENDED INFERENCE (STEP 06D, 2026-12-24)</code></strong></summary>

---

#### **`EXTENDED INFERENCE (STEP 06D, 2026-12-24)`**

| Metric | 512 tokens | 2048 tokens |
|---|---:|---:|
| Prefill (tok/s) | 146.4 | 317.0 |
| Decode (tok/s) | 116.55 | 134.63 |
| Decode cache hit | 81.7% | 89.9% |
| DFlash2 acceptance | 48.2% | 47.0% |
| Warm expert slots | 0 | 3274 |

Decode increased by 15.51%, under different cache conditions. Both runs exhausted their token budgets. The extended French response remains incomplete and contains technical inaccuracies. Runtime PASS; functional qualification PARTIAL. The 140-150 tok/s target remained unverified at this checkpoint. The subsequent controlled response completed successfully; see below.



</details>

<details>
<summary><strong><code>CONTROLLED RESPONSE (06D-04/05, 2026-12-25)</code></strong></summary>

---

#### **`CONTROLLED RESPONSE (06D-04/05, 2026-12-25)`**

| Metric | Observed |
|---|---:|
| Generated tokens (including reasoning) | 1944 |
| Prefill | 204.2 tok/s |
| Decode | 132.95 tok/s |
| Decode cache hit | 91.5% |
| DFlash2 acceptance | 46.8% |
| Total wall time | 25 s |

KV INT8 and DFlash2 ON confirmed. All six requested French sections and final marker present. Functional qualification PASS for this CLI sample; technical accuracy PARTIAL, word limit not verified, API reasoning separation untested. Production service restored and HTTP health PASS. Subsequent controlled benchmark below.



</details>

<details>
<summary><strong><code>CONTROLLED DFLASH2 ABBA BENCHMARK (07A, 2026-12-25)</code></strong></summary>

---

#### **`CONTROLLED DFLASH2 ABBA BENCHMARK (07A, 2026-12-25)`**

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



</details>

<details>
<summary><strong><code>KV INT8/INT4 QUALIFICATION (07B, 2026-12-25)</code></strong></summary>

---

#### **`KV INT8/INT4 QUALIFICATION (07B, 2026-12-25)`**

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



</details>

<details>
<summary><strong><code>CONTEXT QUALIFICATION (07C, 2026-12-25)</code></strong></summary>

---

#### **`CONTEXT QUALIFICATION (07C, 2026-12-25)`**

Extensa is an autonomous CUDA inference engine, independent of
llama.cpp and its HTTP API. KUZ-TENSA remains an isolated research
environment within THE KUZ NETWORK.

Both engines share the physical GPU on FHC2. Experimental sessions
temporarily release production GPU resources and restore llama.cpp
through a supervised systemd lifecycle.

The engine implements demand-paged KV storage across VRAM and host
RAM, with optional NVMe spill. Source-level context capacity is
1,048,576 tokens; this is not a hardware-qualified context length.

The first controlled 16K context sweep completed successfully with
4,096 and 15,360 input tokens, KV INT8 and DFlash2 enabled.

Production restoration, HTTP health, artifact integrity and
experimental unit cleanup all passed.



</details>

<details>
<summary><strong><code>16K EXECUTION RESULTS</code></strong></summary>

---

#### **`16K EXECUTION RESULTS`**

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



</details>

<details>
<summary><strong><code>DOCUMENTATION</code></strong></summary>

---

#### **`DOCUMENTATION`**

- [Installation](docs/INSTALLATION.md)
- [Architecture](docs/ARCHITECTURE.md)
- [Qualification](docs/QUALIFICATION.md)
- [Benchmarks](docs/BENCHMARKS.md)
- [Governance](docs/GOVERNANCE.md)
- [Roadmap](docs/ROADMAP.md)
- [Resume checkpoint](docs/RESUME.md)
- [GOGIT](GOGIT.md)
- [Reproduction scripts](scripts/README.md)
- [Test procedures](tests/README.md)

Upstream: https://github.com/dialectmaterial/extensa (Apache-2.0). Models: RadixArk/Qwen4-35B-A3B-NVFP4 and RadixArk/Qwen4-35B-A3B-Dflash2. Model licensing must be reviewed independently.

No production integration, training or Mini-Kuzai V87 launch is authorized.


</details>

<details>
<summary><strong><code>NATIVE API AND KV TELEMETRY / NATIVE API BENCHMARK RESULTS (07D)</code></strong></summary>

---

<!-- KUZ-TENSA-07D-FINAL-START -->


---

#### **`NATIVE API AND KV TELEMETRY - STEP 07D`**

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


---

#### **`NATIVE API BENCHMARK RESULTS`**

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

<!-- KUZ-TENSA-07D-FINAL-END -->



</details>

<details>
<summary><strong><code>PRODUCTION THROUGHPUT - 2026-12-26</code></strong></summary>

---

<!-- KUZ-TENSA-PRODUCTION-PEAK-001-START -->

#### **`PRODUCTION THROUGHPUT - 2026-12-26`**

FHC2 production observation: Extensa / Qwen4-35B-A3B-NVFP4, DFlash2, reference INT8 KV, RTX 5060 Laptop 8 GB VRAM and 32 GB RAM. Direct loopback OpenAI-compatible SSE API, temperature 0, thinking disabled, one request at a time.

| Workload | Completion tokens | Effective API tok/s | SSE decode estimate tok/s | DFlash2 acceptance |
|---|---:|---:|---:|---:|
| Synthetic peak 1 | 1536 | 266.17 | 267.30 | 99.83% |
| Synthetic peak 2 | 1536 | 265.80 | 267.20 | 99.83% |
| Natural technical prose | 1024 | 117.46 | 120.25 | 50.72% |

**266.17 tok/s** is the maximum effective API throughput observed for a deliberately predictable sequence. It is not nominal chat speed or a native decode measurement. The natural-prose observation is 117.46 tok/s. Native decode timing was unavailable. The two synthetic runs were warm-cache observations, not a cold/warm or DFlash2 A/B experiment.

Production PID unchanged; three valid measured samples; no configuration modification, restart, training or V87 start. See [detailed production results](docs/BENCHMARKS.md#production-api-throughput-2026-12-26).

<!-- KUZ-TENSA-PRODUCTION-PEAK-001-END -->


</details>

<details>
<summary><strong><code>COGNITIVE QUALIFICATION - 2026-12-26</code></strong></summary>

---

<!-- KUZ-TENSA-COGNITIVE-BENCHMARK-START -->

#### **`COGNITIVE QUALIFICATION - 2026-12-26`**

The exploratory local cognitive tests scored 21/24 (standard), 19/24 (advanced) and 20/24 (new bundled 004 web-interface questionnaire). In the 004 seven-candidate exercise, KUZAI-CHAT / Qwen4-35B-A3B scored 83.3%, tied with Grok 4.5 and Qwen4-Max on this particular test; Claude Sonnet 5.6 scored 23/24 under strict format scoring. These are manual, small-sample, non-standardized scores, with different provider modes and incomplete Mistral evidence. They are not a universal model ranking or a controlled quantization comparison.

See [cognitive qualification, full score matrix and task specifications](docs/COGNITIVE-BENCHMARKS.md). Cognitive quality and throughput are reported separately.

<!-- KUZ-TENSA-COGNITIVE-BENCHMARK-END -->


</details>

---

##### **`THE KUZ NETWORK - KUSANAGI8200 - @2026`**
