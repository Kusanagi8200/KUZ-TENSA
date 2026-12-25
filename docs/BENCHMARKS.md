# Benchmark protocol

First run: 46 prompt tokens, context 16384, temperature 0, effort low, max 512 tokens, KV INT8, DFlash2 enabled. Prefill 146.4 tok/s; decode 116.55 tok/s (512 tokens / 4.393 s). DFlash2: 234 rounds, 2.18 tokens/round, 277/575 draft tokens accepted (48.2%). Dense load 1.21 s; experts 6.88 s; draft 0.19 s. Total elapsed 14 s.

Extended run: same prompt (46 tokens), context 16384, temperature 0, effort low, KV INT8, DFlash2 ON, max 2048. Prefill 317.0 tok/s (0.15 s, cache hit 74.8%); decode 134.63 tok/s (2048 / 15.212 s, hit 89.9%). Warm expert slots 3274/10240, warm load 0.82 s. Dense 1.20 s, experts 7.28 s, draft 0.20 s (153.2 MiB). PCIe Gen4 x4. DFlash2 906 rounds, 2.26 tokens/round, 1140/2426 accepted (47.0%). Per round: draft 1.23 ms, target forward 14.16 ms, accept 1.26 ms, total 16.67 ms, reported miss_cpu 4.04 ms. Counters may overlap; do not sum them independently. Total wall time 26 s. Decode gain 15.51% is observational, not attributable to token budget alone because cache conditions differ. Both responses truncated. No controlled A/B benchmark yet.

Historical llama.cpp Qwen3.5 9B Q4_K_M decode: 40.2677 tok/s. Observed ratio 2.89x is descriptive only: different models, prompts and runtimes. No causal speedup claim.

Controlled response 06D-04/05 (2026-12-25): 182 prompt tokens, max 4096, context 16384, temperature 0, effort low, KV INT8, DFlash2 ON. Prefill 204.2 tok/s (0.89 s, hit 69.2%); decode 1944 tokens in 14.622 s (132.95 tok/s, hit 91.5%). Warm slots 3274/10240. DFlash2 882 rounds, 2.20 tokens/round, 1062/2269 accepted (46.8%). Per round: draft 1.27 ms, target forward 13.92 ms, verify 15.21 ms, accept 1.28 ms, total 16.50 ms, miss_cpu 3.51 ms. Counters overlap. Wall time 25 s. Different prompt prevents causal comparison with earlier runs.

07A proposed protocol: three repetitions per condition, alternating DFlash2 OFF/ON, same prompt, model, context 16384, KV INT8, temperature 0, effort low and max 2048 tokens. Qualify cache initialization and CLI options before running. Report actual generated tokens and termination reason, median and spread. No new inference authorized by this document.

Next: paired DFlash2 ON/OFF, INT8/INT4, context sweep and cold/warm runs. Hold model revision, prompt, seed, token budget and power conditions fixed within pairs. Record repetitions, median and spread, prefill, decode, TTFT, wall time, generated versus visible answer tokens, RAM/VRAM, CPU/GPU, disk IO, temperature and power. Record truncation and failures. Do not mix prefill and decode. No benchmark automation has yet been validated.

**THE KUZ NETWORK**

BUILD LOCAL. KEEP CONTROL. OWN THE STACK.

https://github.com/Kusanagi8200
