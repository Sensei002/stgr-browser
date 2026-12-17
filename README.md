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

The repository is in its foundation stage. The first STGR native-shell branding patch is in place (dark crimson/black/gold egui visuals, initial window title, and Windows product metadata). The Windows CI checks repository metadata; the patched Servo build is being validated separately. The STGR-owned Servo fork is still a required integration step.

See [the roadmap](docs/roadmap.md) and [architecture](docs/architecture.md).
