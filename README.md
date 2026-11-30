# linux-sm8150-epsilon

**English** · [简体中文](README.zh-CN.md)

Mainline Linux kernel port for the **Microsoft Surface Duo 1**
(Snapdragon 855 / SM8150 / `epsilon`).

> ⚠️ **Experimental alpha.** This repository currently documents and carries the
> 6.19 bring-up/stability patch line. It is not yet a stable daily-driver kernel.
> The next major engineering task is a clean forward-port to the Linux 7.4 series.

## What is here

- `kernel/series-local/` — local Duo 1 patches `0093`–`0116` applied on top of
  the imported 92-patch linuxduobench baseline;
- `kernel/source.json` — upstream baseline and provenance pins;
- `kernel/pack-abl-image.sh` — ABL-compatible boot image packaging helper;
- `kernel/experiments/stability-20261127/` — source patches and metadata for the
  2026-11 display/UFS stability candidates. Large binary build artifacts are
  intentionally not tracked.

## Baseline and provenance

Current canonical baseline:

- upstream Linux: `v6.19`;
- imported device series: `sam1am/linuxduobench`, branch `duo-safety`,
  commit `96bbd77503c7c03ffa2033a06a39ec7bd0e07fe8`, 92 patches;
- local series: `0093`–`0116` in this repository.

Important provenance note: the tree combines upstream work, community patches
and local experimental fixes. Patch authors and upstream kernel copyright holders
retain their own copyright. Do not remove patch provenance or notices.

## Current device validation state

As of 2026-11-30, the latest experimental installed kernel was
`6.19.0-00114-stabcu`:

- boot/install readback verification: passed;
- Linux boot smoke: passed;
- DSI-1/DSI-2 initialisation: passed in short boot validation;
- controlled UFS hibern8 validation: short pass;
- native GPU validation with `weston-simple-egl`: short pass;
- Waydroid app launch: reproduced a system wedge/loss of connectivity — **open**;
- suspend/resume: **broken/open**;
- long-term runtime wedge stability: **not proven**.

`stabcu` means display candidates P+B/F plus an experimental Samsung UFS
reference-clock ungate timing change. It must not be interpreted as a stable or
upstream-accepted fix set.

## Patch-series status

`0115` was previously malformed in the local canonical series. It has now been
regenerated from the device-validated source state and passes a focused
`git apply --check` against the reconstructed pre-image.

Known caveats:

- `0116` enables AppArmor for Waydroid confinement but integration is still being validated;
- several stability patches are experimental and may be superseded by upstream 7.4 changes;
- not every patch has independent device evidence;
- patch provenance must be reviewed patch-by-patch during the 7.4 forward-port.

## Linux 7.4 forward-port policy

Do not blindly reapply this series to 7.4. For every patch:

1. check whether the fix is already upstream;
2. prefer the upstream implementation when one exists;
3. carry hardware enablement separately from experimental stability work;
4. validate boot, UFS, display, GPU/Waydroid, DP and suspend independently;
5. use RAM boot first; no persistent device write without explicit approval.

## Build boundary

The practical historical build tree was Docker volume `duo-vol`; it is mutable
and is not canonical source. A reproducible public build flow still needs to be
written. Until then, treat this repository primarily as the patch/config source
of truth.

No device partition write belongs in this repository. RAM-boot images with
`fastboot boot` where possible; any installed-boot update or persistent write
requires an explicit operator decision and a verified rollback path.

## License

GPL-2.0-only, following the Linux kernel. See `COPYING` and `LICENSE-SCOPE.md`.
