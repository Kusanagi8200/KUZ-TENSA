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

Binary SHA-256:
- extensa: 91720f8746de693c80e9fc90ac7582cec2583e552c913966850d29ecbe843e37
- extensa-test: feb8cddf2aff3fefea6fee38338f96cde2b82bfa95da4eca4ffe395bd26a1c28

Model manifest SHA-256: f5cd375fd108558bdde960ca2b00ce78bdfcb2de15b615d94d643aab94693f14.
First inference log SHA-256: d3376193e047c65e597a846f7d31afd65c21498e394f1f4db67bdc31bd3ffe48.

Evidence: Git history of reports/terminal/latest.txt and operator-provided 06C terminal output. Raw logs remain local. Historical hashes identify original artifacts, not future builds.

**THE KUZ NETWORK**

BUILD LOCAL. KEEP CONTROL. OWN THE STACK.

https://github.com/Kusanagi8200
