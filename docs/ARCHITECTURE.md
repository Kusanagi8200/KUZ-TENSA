# Architecture

NVMe stores approximately 44 GiB of target weights and 754 MiB of draft weights. Extensa manages expert placement across CPU/system memory and GPU cache; the entire model is not resident in VRAM. Effective PCIe link: Gen4 x4. RTX 5060 Laptop GPU: 8151 MiB. System RAM: 32 GB.

First inference: 3274/10240 GPU expert slots, SC6 packed 10235/10240 experts, five CPU-only outliers. DFlash2 uses 153.2 MiB VRAM, block 8, five layers. KV INT8, context 16384. Cache hit during decode 81.7%.

Existing llama.cpp uses port 8080. Reserved experimental API port 8087 was available during preflight; Extensa API has not yet been qualified. No permanent Extensa service exists.

**THE KUZ NETWORK**

BUILD LOCAL. KEEP CONTROL. OWN THE STACK.

https://github.com/Kusanagi8200
