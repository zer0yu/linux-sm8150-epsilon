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
# DUO_ROOT=<GPT partition name> sets the installed rootfs the stage-1
# initramfs switch_roots to (default "linux" = sda7); DUO_ROOT="" packs a
# workbench-only image that stops in the Dropbear shell. CMDLINE overrides
# the whole kernel cmdline. duo-root-00108/00114 were packed before this
# forwarding existed: they carry no duo.root= and stall in the workbench.
#
# DTBO=<phone dtbo> enables a real overlay merge check; without it the fixed
# dt31 label list (100 labels) is used — matches every image built so far.
set -euo pipefail
OUT=$1; RD=$2; REF=$3; IMG=$4
DUO_ROOT=${DUO_ROOT-linux}
CMDLINE=${CMDLINE:-"rdinit=/init clk_ignore_unused pd_ignore_unused console=tty0 loglevel=7 panic=10 fbcon=font:TER16x32 fbcon=rotate:1 consoleblank=0"}
[ -n "$DUO_ROOT" ] && CMDLINE="$CMDLINE duo.root=$DUO_ROOT"
ABL_TOOL=${ABL_TOOL:-$(dirname "$0")/abl}
[ -f "$ABL_TOOL/make-abl-image.sh" ] || {
	echo "missing $ABL_TOOL/make-abl-image.sh — copy tools/linux/abl/ +"
	echo "tools/linux/abl-bootimg.py from linuxduobench next to this script"
	exit 1; }
DTB=$OUT/arch/arm64/boot/dts/qcom/sm8150-microsoft-surface-duo.dtb
KER=$OUT/arch/arm64/boot/Image.gz
REL=$(cat "$OUT/include/config/kernel.release")
echo "packing $IMG for $REL"
echo "cmdline: $CMDLINE"
bash "$ABL_TOOL/make-abl-image.sh" "$DTB" "$KER" "$RD" "$REF" "$IMG" "$CMDLINE"
