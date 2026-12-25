# Roadmap

<!-- KUZ-TENSA-07C-FINAL-START -->

## Current roadmap checkpoint (2026-12-25)

| Step | Scope | Status |
|---|---|---|
| 07A | Controlled DFlash2 comparison | CLOSED WITH RESERVATIONS |
| 07B | INT8 versus INT4 qualification | CLOSED WITH RESERVATIONS |
| 07C | Context scaling through 64K | OPERATIONALLY COMPLETE |
| 07C extension | Experimental 128K qualification | PROPOSED |
| 07D-E | Cold/warm cache and KV telemetry | PROPOSED |
| 08A-B | Isolated REST API, SSE and tool calling | PLANNED |
| 08 extension | Extended semantic qualification | PROPOSED |
| 09 | Stability and restoration | PLANNED |
| 10 | Final experimental report | PLANNED |
| 11 | Integration decision | LOCKED |

The prepared 128K corpus contains 130048 input tokens,
with configured context 131072 and generation limit 512.

Explicit authorization is required before execution.
INT8 remains the reference KV mode.

No automatic NVMe spill experiment, permanent service,
training, Mini-Kuzai V87 launch or production integration
is authorized.

<!-- KUZ-TENSA-07C-FINAL-END -->


Completed: repository registration, hardware preflight, isolated dependencies, native build, CPU/GPU tests, model download and local integrity checks, first CLI inference and log review.

Next:
- 06D-01 through 06D-03: completed, runtime PASS; response completeness FAIL and technical accuracy PARTIAL
- 06D-04/05: completed; CLI sample functional PASS, technical accuracy PARTIAL; marker detector false negative identified. API reasoning separation remains for 08B.
- 06D-06: documentation consolidation; detector correction specified, implementation pending.
- 07A: closed with reservations; +102.74% native paired statistic, final receipt PASS.
- 07B: closed with reservations; INT4 numerical gate FAIL, INT8 retained, level 2 deferred; final documentation receipt PASS.
- 07C-01: hardware and context preflight PASS.
- 07C-02A through 02K: engine limits, tokenization, corpus generation, safety policy, supervisor, systemd recovery and launcher qualification complete.
- 07C-03: 16K execution and performance analysis PASS; semantic qualification PARTIAL.
- 07C-04: 32K benchmark PASS in GPU-exclusive mode.
- 07C-05: 64K benchmark PASS in GPU-exclusive mode.
- 07C-06: consolidated context scaling analysis complete.
- 07C-07: consolidated documentation checkpoint.
- 128K: corpus prepared, execution not authorized.
- 07D-E: cold/warm cache and telemetry
- 08A-B: isolated REST API, SSE and tool calling
- 09: stability and restoration
- 10: final experimental report
- 11: integration decision (locked pending explicit authorization)

No training or V87 launch.

**THE KUZ NETWORK**

BUILD LOCAL. KEEP CONTROL. OWN THE STACK.

https://github.com/Kusanagi8200
