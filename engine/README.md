# Servo engine integration

STGR Browser is based on Servo's native desktop shell and rendering engine. The shell currently uses Rust, egui, and winit; the upstream Windows build target is the MSVC x64 toolchain.

## Pinned baseline

The tested source revision is recorded in [servo.lock](servo.lock). Do not build against floating `main` in CI or releases.

The current repository was supplied as an empty standalone GitHub repository, not as a GitHub fork of `servo/servo`. To keep the first engine build reproducible without pretending this repository already contains Servo's full source history, CI checks out the exact upstream commit from the lock file.

## Current STGR patch series

The first branded-shell changes are maintained as patch files under `patches/servo/` in the STGR Browser repository. The build workflow applies them to the pinned Servo checkout before compiling. They currently set the native egui visual palette, the initial window title, and Windows product metadata. The first full compile is still being validated.

## Fork migration requirement

The selected long-term architecture is a maintained Servo fork. Before substantial engine customization:

1. Establish the STGR-owned Servo fork (preserving the upstream history).
2. Update the lock file to the fork URL and a reviewed commit SHA.
3. Add an `upstream` remote and document the merge/rebase policy.
4. Keep browser-specific changes isolated in the servoshell/browser modules.
5. Run the Windows engine build and smoke tests before merging engine updates.

Until that migration is complete, the pinned upstream checkout is only a build baseline. It is not yet the maintained fork.

## Build target

The initial target is the upstream `servoshell` binary on Windows x64. No STGR release should be published from this baseline build. A branded browser release becomes valid only after the STGR native shell and browser behavior are integrated.
