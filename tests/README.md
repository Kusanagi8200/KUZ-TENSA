# Test procedures

Reference scripts are not independently executed yet. CPU tests may run with llama.cpp active. GPU tests and inference require an explicitly authorized maintenance session with llama.cpp already stopped by the operator. Restore llama.cpp immediately afterward and verify port 8080 health. The scripts intentionally do not manage systemd.

Run bash tests/cpu.sh, or bash tests/gpu.sh in the authorized session. For inference, set MODEL_MANIFEST to a verified SHA-256 manifest and run bash tests/inference.sh. Review generated text and DFlash2 activation separately; exit zero alone is not functional acceptance.

**THE KUZ NETWORK**

BUILD LOCAL. KEEP CONTROL. OWN THE STACK.

https://github.com/Kusanagi8200
