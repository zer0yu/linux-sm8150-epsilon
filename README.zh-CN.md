# linux-sm8150-epsilon（中文）

[English](README.md) · **简体中文**

Surface Duo 1（Snapdragon 855 / SM8150 / `epsilon`）的 mainline Linux 内核补丁仓库。

> ⚠️ **实验性 alpha。** 当前公开内容是 6.19 bring-up/stability patch line，不是稳定日用内核。下一阶段重点是将经过审查的硬件支持和稳定性修复移植到 Linux 7.4。

## 内容

- `kernel/series-local/`：本地 Duo 1 补丁 `0093`–`0116`；
- `kernel/source.json`：上游 baseline 与 provenance pin；
- `kernel/pack-abl-image.sh`：ABL 兼容 boot image 打包辅助脚本；
- `kernel/experiments/stability-20261127/`：2026-11 显示/UFS 稳定性实验的源码补丁与元数据；大二进制 artifact 不进入 Git。

## 当前基线

- upstream Linux：`v6.19`；
- imported device series：`sam1am/linuxduobench` `duo-safety` @ `96bbd77503c7c03ffa2033a06a39ec7bd0e07fe8`；
- local series：本仓库 `0093`–`0116`。

## 当前验证状态

截至 2026-11-30，最近安装的实验内核是 `6.19.0-00114-stabcu`：

- boot/install readback：通过；
- Linux boot smoke、双 DSI 初始化、短时 UFS hibern8、短时 native GPU：通过；
- Waydroid app launch：可复现系统 wedge/失联，未解决；
- suspend/resume：broken；
- 长时 runtime wedge 稳定性：未证明。

## 7.4 移植原则

不要盲目把全部 patch 移到 7.4。每个 patch 都必须先确认 upstream 是否已有等价修复；硬件 enablement 与实验性 stability hack 分开处理；boot、UFS、display、GPU/Waydroid、DP、suspend 分别验证。优先 RAM boot，不做未授权 persistent device write。

## License

GPL-2.0-only。见 `COPYING` 与 `LICENSE-SCOPE.md`。
