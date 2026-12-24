#!/usr/bin/env bash
set -Eeuo pipefail
test "$(systemctl show -p ActiveState --value llama-server-a.service)" = inactive
cd /opt/KUZ-TENSA/extensa
export LD_LIBRARY_PATH=/opt/KUZ-TENSA/deps/root/usr/lib/x86_64-linux-gnu:/usr/local/cuda-13.2/lib64
export CUDA_VISIBLE_DEVICES=0
timeout --kill-after=15s 600 ./build/extensa-test
