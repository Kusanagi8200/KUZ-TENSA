# Installation record

Validated host: FHC2, Ubuntu 24.04.5 LTS, glibc 2.39, GCC/G++ 13.3.0, Python 3.12.3, Ninja 1.11.1, CUDA toolkit 13.2.86, NVIDIA driver 580.178.04. Driver reports CUDA 13.0; a native SM120a kernel executed successfully with runtime 13.2.

Isolated root: /opt/KUZ-TENSA. Source: extensa/; dependencies: deps/root/; models: models/; logs: logs/; Python environment: .venv/. Existing services and global packages were not modified.

## Reproduction order

1. Review disk space (at least 46 GB for models alone), GPU, compiler, upstream licenses and source commit.
2. Create isolated Python venv; install huggingface_hub inside it. Download target and draft using scripts/download-models.sh. Original downloads were not revision-pinned; reproduction requires explicit revision hashes.
3. Download Ubuntu packages with apt download, without apt install: liburing-dev and liburing2 version 2.5-1build1; libpcre2-dev, libpcre2-8-0, libpcre2-16-0, libpcre2-32-0 and libpcre2-posix3 version 10.42-4ubuntu2.2. Verify package provenance and SHA-256, then extract using dpkg-deb -x into deps/root. Do not upgrade system PCRE2.
4. Clone upstream into extensa and checkout detached commit 77dec51a85e1c1587d9c4db0708aba0745175ed7 (v0.8.1-68-g77dec51).
5. Run scripts/build.sh on the prepared source and dependencies. Verify ldd and binary hashes.
6. Verify all model files against upstream revision metadata and SHA-256 manifest. Original local verification covered 41 files; exact remote revision IDs remain to be recorded.
7. Run CPU tests, then explicitly authorized GPU tests and inference. Restore existing service and verify HTTP health after each GPU session.

The scripts are reconstructed from successful terminal procedures, not independently executed as repository files. No automatic installation or deployment is configured.

**THE KUZ NETWORK**

BUILD LOCAL. KEEP CONTROL. OWN THE STACK.

https://github.com/Kusanagi8200
