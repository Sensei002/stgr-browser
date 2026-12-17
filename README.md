# STGR Browser

A Windows-first native Rust browser built around a customized Servo engine.

## Project direction

- **Application UI:** native Rust desktop UI (egui/winit foundation from Servo's shell).
- **Web engine:** Servo, pinned to a reviewed upstream commit for the initial baseline; the STGR native-shell theme is applied as a checked patch. An STGR-owned Servo fork remains a required next engine-integration step.
- **Initial target:** Windows x64.
- **CI/CD:** GitHub Actions.
- **Release distribution:** portable Windows package first; installer later.

## Brand palette

- Dark crimson: `#7A2028`
- Near-black: `#101012`
- Dark gold: `#A78332`
- Warm light text: `#E8E1D6`

The palette is defined centrally in `branding/theme.json`.

## Branches

- `main`: stable releases.
- `development`: active integration and feature work.

## Status

The repository is in its foundation stage. The first milestone is a reproducible Windows build of the pinned Servo baseline. Browser-specific UI and features will be added only after the engine build is verified.

See [the roadmap](docs/roadmap.md) and [architecture](docs/architecture.md).
