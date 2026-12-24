#!/usr/bin/env bash
set -Eeuo pipefail
cd /opt/KUZ-TENSA/extensa
export LD_LIBRARY_PATH=/opt/KUZ-TENSA/deps/root/usr/lib/x86_64-linux-gnu:/usr/local/cuda-13.2/lib64
export CUDA_VISIBLE_DEVICES=""
timeout 300 nice -n 10 ./build/extensa-test --cpu-only
