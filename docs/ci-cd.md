# GitHub Actions CI/CD

## Branch policy

- `main`: stable and release-ready only.
- `development`: integration branch for browser work.
- `feature/*`: focused changes, merged into `development` by pull request.
- Servo upstream updates: reviewed synchronization pull requests; never auto-merge engine updates.

Protect `main` with a required successful CI check and pull-request review. Require branches to be up to date before merging where practical.

## Workflows

### `ci.yml` — fast required checks

Runs for pull requests and pushes to `development` and `main`. Validates the repository structure, theme JSON, Servo lock metadata, and project documentation. It should remain fast enough to run on every change.

The stable required check should be an always-present aggregate job named `ci-success`, so conditional jobs do not leave branch protection waiting for a skipped check.

### `engine-windows.yml` — expensive engine build

Runs manually and when engine integration, patches, or build scripts change. Uses a Windows x64 runner, checks out the exact SHA in `engine/servo.lock`, bootstraps Servo, builds the release shell, runs smoke checks, and uploads a diagnostic engine artifact.

This baseline artifact is for engineering validation only. It must not be published as an STGR Browser release until the branded browser shell is implemented.

### `upstream-check.yml` — upstream drift

Runs weekly and manually. Compares the pinned revision with Servo's upstream default branch and reports a newer commit. It must not update the lock or merge engine changes automatically.

### Security and dependency maintenance

Use Dependabot for GitHub Actions updates. When a Cargo workspace is introduced, add Rust dependency auditing and license checks against the actual dependency graph.

## Release policy

- Tag format: `vMAJOR.MINOR.PATCH`.
- Release only from `main`.
- Build from the tag's exact source and pinned Servo revision.
- Run a clean Windows runtime smoke test.
- Package all required binaries, resources, licenses, and runtime dependencies.
- Generate SHA-256 checksums.
- Publish a portable ZIP first; add an installer after upgrade/uninstall behavior is tested.
- Do not claim Chromium extension or DRM compatibility unless independently tested.

## Caching

Cache Cargo registry and Git dependencies first. Add target-directory caching only after measuring cache size, hit rate, and restore time. Avoid caching unstable or incomplete build outputs. Pin action versions and keep the Rust/Servo toolchain aligned with the engine revision.
