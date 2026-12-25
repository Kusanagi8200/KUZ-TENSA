# Resume checkpoint - 2026-12-25

Series 06 and 07A performance review complete with scientific reservations. No further inference authorized by this documentation update.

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

Resume: verify clean local main, fast-forward documentation, verify remote sync and publish final receipt. Then prepare 07B read-only KV INT8/INT4 preflight; await explicit authorization before GPU inference or production service stop. Marker detector implementation remains pending.

Then 07B-E controlled benchmarks, 08A-B isolated API port 8087 and SSE/tool calls, 09 stability, 10 report, 11 locked integration decision. No training, V87, global package/driver/CUDA changes or production integration. Reference scripts not independently tested. No raw logs in Git.

---

##### **`THE KUZ NETWORK - KUSANAGI8200 - @2026`**
