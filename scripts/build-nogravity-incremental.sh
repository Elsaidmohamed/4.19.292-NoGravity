#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT_DIR"

export ARCH=arm64
export LLVM=1
export LLVM_IAS=1
export CROSS_COMPILE="${CROSS_COMPILE:-aarch64-linux-gnu-}"
export CROSS_COMPILE_COMPAT="${CROSS_COMPILE_COMPAT:-arm-linux-gnueabi-}"

# Prefer the self-contained toolchain unpacked from this project's Release asset.
if [[ -d "$ROOT_DIR/toolchain/clang-14/bin" ]]; then
  export PATH="$ROOT_DIR/toolchain/clang-14/bin:$PATH"
elif [[ -d /tmp/llvm14-tools ]]; then
  export PATH="/tmp/llvm14-tools:$PATH"
fi

if [[ -d "$ROOT_DIR/toolchain/cross/bin" ]]; then
  export PATH="$ROOT_DIR/toolchain/cross/bin:$PATH"
fi

if ! command -v clang >/dev/null 2>&1; then
  echo "Clang 14 غير موجود. فك toolchain/clang-14 من Release asset أولًا." >&2
  exit 1
fi

make O=out \
  ARCH=arm64 LLVM=1 LLVM_IAS=1 \
  CROSS_COMPILE="$CROSS_COMPILE" \
  CROSS_COMPILE_COMPAT="$CROSS_COMPILE_COMPAT" \
  Image.gz dtbo.img

printf '\nBuild outputs:\n'
sha256sum out/arch/arm64/boot/Image \
          out/arch/arm64/boot/Image.gz \
          out/arch/arm64/boot/dtbo.img
