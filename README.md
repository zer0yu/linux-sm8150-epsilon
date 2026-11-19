# linux-sm8150-epsilon

Mainline Linux kernel port for the Microsoft Surface Duo 1
(Snapdragon 855 / SM8150 / `epsilon`).

Baseline: Linux v6.19 + the linuxduobench Duo 1 patch series (92 patches),
pinned in `kernel/source.json`. Built via the upstream
`tools/linux/kernel/build.sh` flow inside the workspace
`openduo1-build:trixie` container (see `docs/` and the workspace
`state/STATUS.md`).

Safety: this repo never writes device partitions. Boot images are RAM-booted
with `fastboot boot` only.
