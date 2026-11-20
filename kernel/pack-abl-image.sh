#!/bin/bash
# SPDX-License-Identifier: GPL-2.0-or-later
# Pack a duo-root Android boot image for ABL `fastboot boot` (RAM-only; the
# phone's boot storage is never written — see workspace safety rules).
#
# Wraps linuxduobench tools/linux/abl/make-abl-image.sh; run inside the
# openduo1-build:trixie container (dtc, fdtoverlay, fdtget, python3 needed).
#
# usage: pack-abl-image.sh <build-out> <ramdisk.cpio.gz> <ref.img> <out.img>
#   <build-out>  kbuild output dir (contains arch/arm64/boot/{Image.gz,
#                dts/qcom/sm8150-microsoft-surface-duo.dtb} and
#                include/config/kernel.release)
#   <ramdisk>    stage-1 initramfs cpio.gz (duo-initramfs: firmware link init +
#                duo.root selector; ESP ro only — under 40 MiB for ABL)
#   <ref.img>    any boot image this phone's ABL accepts; header v2 + load
#                addresses are copied from it. Use the last device-verified
#                duo-root-*.img (e.g. 00095-dtfix2) or the phone's own boot
#   <out.img>    result; name it duo-root-$(cat .../kernel.release).img
#
# DTBO=<phone dtbo> enables a real overlay merge check; without it the fixed
# dt31 label list (100 labels) is used — matches every image built so far.
set -euo pipefail
OUT=$1; RD=$2; REF=$3; IMG=$4
ABL_TOOL=${ABL_TOOL:-$(dirname "$0")/abl}
[ -f "$ABL_TOOL/make-abl-image.sh" ] || {
	echo "missing $ABL_TOOL/make-abl-image.sh — copy tools/linux/abl/ +"
	echo "tools/linux/abl-bootimg.py from linuxduobench next to this script"
	exit 1; }
DTB=$OUT/arch/arm64/boot/dts/qcom/sm8150-microsoft-surface-duo.dtb
KER=$OUT/arch/arm64/boot/Image.gz
REL=$(cat "$OUT/include/config/kernel.release")
echo "packing $IMG for $REL"
bash "$ABL_TOOL/make-abl-image.sh" "$DTB" "$KER" "$RD" "$REF" "$IMG"
