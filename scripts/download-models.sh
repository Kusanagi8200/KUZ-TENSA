#!/usr/bin/env bash
set -Eeuo pipefail
umask 077
BASE=/opt/KUZ-TENSA
: "${TARGET_REVISION:?Set verified target revision SHA}"
: "${DRAFT_REVISION:?Set verified draft revision SHA}"
[[ "$TARGET_REVISION" =~ ^[0-9a-f]{40}$ && "$DRAFT_REVISION" =~ ^[0-9a-f]{40}$ ]]
test -x "$BASE/.venv/bin/hf"
test ! -e "$BASE/models/qwen4-35b-a3b-nvfp4"
test ! -e "$BASE/models/qwen4-35b-a3b-dflash2"
export HF_HOME="$BASE/cache" HF_HUB_DISABLE_TELEMETRY=1 HF_HUB_DISABLE_IMPLICIT_TOKEN=1
"$BASE/.venv/bin/hf" download RadixArk/Qwen4-35B-A3B-NVFP4 --revision "$TARGET_REVISION" --local-dir "$BASE/models/qwen4-35b-a3b-nvfp4"
"$BASE/.venv/bin/hf" download RadixArk/Qwen4-35B-A3B-Dflash2 --revision "$DRAFT_REVISION" --local-dir "$BASE/models/qwen4-35b-a3b-dflash2"
echo DOWNLOAD_STATUS=PASS
