# Resume checkpoint - 2026-12-25

<!-- KUZ-TENSA-07C-FINAL-START -->

## Latest operational resume checkpoint (2026-12-25)

This checkpoint supersedes earlier operational status descriptions.

Host: fhc2.
Repository: /root/GitHub-KUZ-TENSA/KUZ-TENSA.
Runtime: /opt/KUZ-TENSA.
Python: /opt/KUZ-TENSA/.venv/bin/python.

Current validated state:

- STEP 07C-08C completed successfully.
- Context scaling operationally validated through 131072 tokens.
- Actual maximum validated input: 130048 tokens.
- Decode throughput at 128K: 91.19 tokens/s.
- Prefill throughput at 128K: 947.0 tokens/s.
- Prefill duration: 137.33 seconds.
- Peak VRAM: 7648 MiB.
- Peak GPU temperature: 58 C.
- Minimum available RAM: 10130.67 MiB.
- Final contextual markers: 15/15 across five runs.
- Temporary experimental unit removed.
- Final GPU memory usage: 2 MiB.

Evidence directories:

- 16K: /opt/KUZ-TENSA/logs/07C-03-20261225T161527Z-mVptcq
- 16K analysis: /opt/KUZ-TENSA/logs/20261225T162147Z-07C-03A-ALvIBy
- 32K: /opt/KUZ-TENSA/logs/07C-04-20261225T164509Z-BAHvOO
- 64K: /opt/KUZ-TENSA/logs/07C-05-20261225T165259Z-9B7peD
- 128K: /opt/KUZ-TENSA/logs/07C-08-20261225T170850Z-WA5yBv
- Final analysis: /opt/KUZ-TENSA/logs/20261225T171437Z-07C-08C-DX1U5q

Qualified 128K launcher:

/opt/KUZ-TENSA/logs/20261225T170629Z-07C-08A-wFKX7h

The llama-server-a.service remains stopped and disabled.
Port 8080 remains intentionally unavailable.
Reactivation requires an explicit operator decision.

Next proposed action: STEP 07D-E memory and cache instrumentation.

Before proceeding:

1. Verify the latest GOGIT receipt and Git synchronization.
2. Inspect native Extensa KV placement and cache counters.
3. Identify existing runtime diagnostic capabilities.
4. Define measurable VRAM, RAM and NVMe indicators.
5. Preserve existing qualified binaries and launchers.
6. Obtain authorization before new GPU experiments.

No context beyond 128K, intentional NVMe spill experiment,
training, V87 launch, permanent service installation or
automatic production integration is authorized.

Operational qualification: PASS.
Scientific qualification: PARTIAL.

<!-- KUZ-TENSA-07C-FINAL-END -->


Series 06, 07A and 07B closed with scientific reservations. Series 07C operationally complete through 128K. Scientific qualification remains partial. No further inference authorized by this documentation update.

FHC2 root; repository /root/GitHub-KUZ-TENSA/KUZ-TENSA; runtime /opt/KUZ-TENSA; upstream commit 77dec51a85e1c1587d9c4db0708aba0745175ed7. RTX 5060 Laptop 8151 MiB, 32 GB RAM, CUDA toolkit 13.2.86, driver 580.178.04. Models Qwen4-35B-A3B-NVFP4 and DFlash2, locally verified 41-file manifest /opt/KUZ-TENSA/logs/model-sha256-JYPal5. Exact HF revisions still to record.

Historical GOGIT receipt: 06D-04, 2026-12-25T14:15:12Z. Operator review 06D-05 verified log /opt/KUZ-TENSA/logs/controlled-response-20261225T141438Z.log, SHA-256 aaa29166f6f9c16832b389fbdd58649c26f2bac62b3e3a2ed9509f58dc1b18ac. Decode 132.95 tok/s, 1944 generated tokens, KV INT8 and DFlash2 ON. Complete French response, technical accuracy PARTIAL. Marker present despite detector false negative. llama.cpp active and HTTP health PASS. Documentation backup verified at /root/KUZ-TENSA-backups/20261225T142143Z-06D-06-sU0YCE, base commit 68084fc0f59e5989707a74e945d55ff82b82951c.

Latest benchmark receipt: 07A-05, 2026-12-25T14:40:52Z. Run directory /opt/KUZ-TENSA/logs/20261225T143303Z-07A-04-UfSkiM; JSON SHA-256 387544b801387db57dc21f30232e08f7fc060e1e61de4ea5de4ee8851a5e88fa. Documentation backup /root/KUZ-TENSA-backups/20261225T144348Z-07A-06-H3Nibk; base c9cf43f38f7eaef6bfb88829b7cb0b96afe7c2f4.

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

07B local benchmark directory: /opt/KUZ-TENSA/logs/20261225T145603Z-07B-03-MtKRDM. KLD directory: /opt/KUZ-TENSA/logs/20261225T151025Z-07B-05B-K4rjoj. Documentation backup: /root/KUZ-TENSA-backups/20261225T151830Z-07B-06-t7pUa4; base 9f1480c373f912ff3a9287b05499f29e5de07503.

Resume: verify repository synchronization and 07C-03 artifact integrity. Extract actual prefill, decode and generated token metrics from local outputs. Review marker retrieval in the final-answer segment. Do not repeat the validated CPU preparation. Await explicit authorization before the 32K benchmark or any new production interruption.

Then 07C-E controlled benchmarks, 08A-B isolated API port 8087 and SSE/tool calls, 09 stability, 10 report, 11 locked integration decision. No training, V87, global package/driver/CUDA changes or production integration. Reference scripts not independently tested. No raw logs in Git.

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

---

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

### Resume checkpoint

Next step: 07E - controlled cold/warm cache qualification.

Preserve the validated native Extensa binary and INT8
reference mode. Use controlled, reproducible workloads
and distinguish expert cache, Radix prefix cache,
filesystem cache and persistent disk prefix cache.

The production llama-server-a.service remains stopped
and disabled by explicit operator decision.
Do not restart or enable it automatically.

Experimental API port 8087 is closed after testing.
No permanent Extensa service is authorized.

SSE streaming, tool calling, extended semantic evaluation,
long-duration stability and final integration remain pending.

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

#### **`CURRENT PRODUCTION CHECKPOINT - 2026-12-26`**

Extensa / Qwen4-35B-A3B is the active FHC2 production inference backend on loopback port 8087, with DFlash2, INT8 KV and 16384 configured context capacity. Previous temporary-API and llama.cpp restoration notes above describe historical experiments.

PRE-V87-02I final infrastructure qualification passed: agents, training telemetry, monitor, CUDA, services, timers and local/remote/external mirrors were verified. The model was not restarted by the subsequent peak throughput test.

`EXTENSA-PRODUCTION-PEAK-001` observed 266.17 and 265.80 effective API tok/s on two warm, deliberately repetitive 1536-token requests with 99.83% DFlash2 acceptance, and 117.46 effective API tok/s on one 1024-token natural-prose request (50.72% acceptance). Maximum post-first-fragment SSE estimate 267.30 tok/s; native decode rate unavailable. These are exploratory observations, not matched-workload cross-model benchmarks.

No training, BLIND access or V87 start. See [BENCHMARKS.md](BENCHMARKS.md#production-api-throughput-2026-12-26) for details.

<!-- KUZ-TENSA-PRODUCTION-PEAK-001-END -->

---

<!-- KUZ-TENSA-COGNITIVE-BENCHMARK-START -->

#### **`COGNITIVE EVALUATION CHECKPOINT - 2026-12-26`**

Local 001/002/004 exploratory cognitive scores: 21/24, 19/24, 20/24. BENCHMARK-004 used the same bundled questionnaire across KUZAI-CHAT and six external web interfaces; local scored 83.3% on that set. Mistral score provisional; provider modes and backend versions not fully controlled; no claim of general model equivalence.

See [COGNITIVE-BENCHMARKS.md](COGNITIVE-BENCHMARKS.md) for scores, protocol, task specifications and limitations. Preserve deterministic resource-scheduling, JSON validation and transaction-reconciliation guards. Documentation only: no training, BLIND access, service restart or V87 start requested by this checkpoint. The prior global infrastructure closure remains the last separately attested system-state receipt.

<!-- KUZ-TENSA-COGNITIVE-BENCHMARK-END -->

---

##### **`THE KUZ NETWORK - KUSANAGI8200 - @2026`**
