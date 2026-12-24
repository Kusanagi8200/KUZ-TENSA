#!/usr/bin/env bash
set -Eeuo pipefail
BASE=/opt/KUZ-TENSA
: "${MODEL_MANIFEST:?Set path to verified model manifest}"
test "$(systemctl show -p ActiveState --value llama-server-a.service)" = inactive
sha256sum -c "$MODEL_MANIFEST"
cd "$BASE/extensa"
export LD_LIBRARY_PATH="$BASE/deps/root/usr/lib/x86_64-linux-gnu:/usr/local/cuda-13.2/lib64"
export CUDA_VISIBLE_DEVICES=0 XDG_CACHE_HOME="$BASE/runtime-cache"
timeout --kill-after=15s 600 ./build/extensa generate "$BASE/models/qwen4-35b-a3b-nvfp4" --dflash "$BASE/models/qwen4-35b-a3b-dflash2" --ctx 16384 --effort low --temp 0.0 --max-tokens 512 --prompt "Explain in French how Linux manages virtual memory, physical RAM, page cache and swap. Provide a structured technical explanation."
