# KUZ-TENSA

Experimental local MoE inference laboratory within THE KUZ NETWORK. Evaluates Extensa independently of the existing llama.cpp infrastructure.

## First validated results (2026-12-24)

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

The first response was truncated by its token budget, including reasoning tokens. Functional response quality and reproducible benchmark performance remain unqualified. The 140-150 tok/s decode target is not yet reached. Existing llama.cpp service was restored and its health endpoint passed.

## Documentation

- [Installation](docs/INSTALLATION.md)
- [Architecture](docs/ARCHITECTURE.md)
- [Qualification](docs/QUALIFICATION.md)
- [Benchmarks](docs/BENCHMARKS.md)
- [Governance](docs/GOVERNANCE.md)
- [Roadmap](docs/ROADMAP.md)
- [GOGIT](GOGIT.md)
- [Reproduction scripts](scripts/README.md)
- [Test procedures](tests/README.md)

Upstream: https://github.com/dialectmaterial/extensa (Apache-2.0). Models: RadixArk/Qwen4-35B-A3B-NVFP4 and RadixArk/Qwen4-35B-A3B-Dflash2. Model licensing must be reviewed independently.

No production integration, training or Mini-Kuzai V87 launch is authorized.

**THE KUZ NETWORK**

BUILD LOCAL. KEEP CONTROL. OWN THE STACK.

https://github.com/Kusanagi8200
