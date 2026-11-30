# stability-20261127 experiment series

Status: host-side builds complete; no device test.

Base: content-verified Docker `/work/linux-duo-src` copied bit-for-bit to independent Docker trees. The base is upstream v6.19 `05f7e89ab9731565d8a62e3b5d1ec206485eeb0b` + duobench-92 + local series through the semantic 0115 change. The canonical production tree is not modified.

## Candidates

- `candidate-p-opp/`: upstream OPP zero-vote fixes `bc1dccc`, `811c389`, `cebfa99`, `06b7ba2`, plus a documented local DP adaptation for the two pre-refactor teardown paths not covered by upstream `cebfa99`.
- `candidate-b-bandwidth/`: upstream `480ba24aa34031c898d0a711405664cd947bbee4` only.
- `candidate-f-frame-pending/`: reworked frame-pending ordering patch. Unlike Michael Burch's FROMLIST v2, it also suppresses CRTC frame completion ownership for CWB writeback encoders (`encoder_type == DRM_MODE_ENCODER_VIRTUAL && cwb_mask != 0`); writeback jobs still complete independently through `drm_writeback_signal_completion()`. The same ownership test is applied to frame-done timeout error injection.

Each directory contains the input patches and `applied.diff`, the exact diff between the copied base tree and the candidate tree.

## Build results

- Candidate P: PASS, release `6.19.0-00114-stabp`, boot image SHA-256 `b931a2cfc8f754632e172994d7808f10b41d55ae4e694481ed20aa9723ab9d7a`.
- Candidate B: PASS, release `6.19.0-00114-stabb`, boot image SHA-256 `d573b2e9098f34d94c879186faf2bbf184e952ba2c05759c4b31af9672942ff9`.
- Candidate F: PASS, release `6.19.0-00114-stabf`, boot image SHA-256 `34c60dde111a64c88beed5006253667a15a482f95aae9e8e04fff08b5f297917`.

Per-candidate host artifact copies, config, logs and SHA-256 manifests are under `artifacts/candidate-{p,b,f}/`. Build metadata, patch-series apply checks and whitespace checks are under `build-metadata/`. The full Phase 6 report is `work-packages/kernel-driver-port/stability-fix/reports/stability/phase6-report.md`.

## Control variables

- `clk_ignore_unused pd_ignore_unused` remain unchanged.
- No GPU, remoteproc, suspend, or DP hotplug/link-training series is included.
- Timer changes are excluded: no controlled trace showed `frame done timeout`, and Jun Nie's posted implementation was rejected upstream.

## Safety

No production tree overwrite, no flash, no boot-chain/partition write, no persistent device state change. Any RAM-boot test requires separate exact user approval.
