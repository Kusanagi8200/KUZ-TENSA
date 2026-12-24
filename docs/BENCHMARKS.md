# Benchmark protocol

First run: 46 prompt tokens, context 16384, temperature 0, effort low, max 512 tokens, KV INT8, DFlash2 enabled. Prefill 146.4 tok/s; decode 116.55 tok/s (512 tokens / 4.393 s). DFlash2: 234 rounds, 2.18 tokens/round, 277/575 draft tokens accepted (48.2%). Dense load 1.21 s; experts 6.88 s; draft 0.19 s. Total elapsed 14 s.

Historical llama.cpp Qwen3.5 9B Q4_K_M decode: 40.2677 tok/s. Observed ratio 2.89x is descriptive only: different models, prompts and runtimes. No causal speedup claim.

Next: complete-response qualification, then paired DFlash2 ON/OFF, INT8/INT4, context sweep and cold/warm runs. Hold model revision, prompt, seed, token budget and power conditions fixed within pairs. Record repetitions, median and spread, prefill, decode, TTFT, wall time, generated versus visible answer tokens, RAM/VRAM, CPU/GPU, disk IO, temperature and power. Record truncation and failures. Do not mix prefill and decode. No benchmark automation has yet been validated.

**THE KUZ NETWORK**

BUILD LOCAL. KEEP CONTROL. OWN THE STACK.

https://github.com/Kusanagi8200
