# Roadmap

## M0 — Repository and engine baseline

- [x] Initialize repository and branch policy.
- [x] Define STGR dark crimson / black / dark gold brand tokens.
- [x] Pin an exact Servo upstream revision.
- [x] Add a checked patch series for STGR native egui colors, initial window title, and Windows product metadata.
- [x] Add a patch-application script and wire it into the Windows engine job.
- [x] Pass repository metadata and branding validation in GitHub Actions.
- [ ] Establish the STGR-owned Servo fork (requires GitHub repository-fork creation; not exposed by the connected GitHub actions).
- [ ] Complete and verify the patched Windows x64 Servo build in GitHub Actions.

## M1 — Native browser shell

- Customize the Servo desktop shell with STGR branding.
- Establish the native window, toolbar, tab strip, and address/search bar.
- Implement back, forward, reload, stop, and navigation status.
- Add a useful new-tab/home screen.
- Keep site rendering independent of the browser-chrome theme.

## M2 — Browser essentials

- Multiple tabs and windows.
- Bookmarks and browsing history.
- Downloads manager.
- Session restore.
- Search engine configuration.
- Basic profiles and private windows.

## M3 — Privacy and compatibility

- Cookie and site-permission controls.
- Tracker/ad-blocking foundation.
- Media playback and audio testing.
- Website compatibility test set.
- Performance and memory profiling.

## M4 — Distribution

- Portable Windows ZIP.
- Clean-machine installation/runtime tests.
- Installer and upgrade/uninstall tests.
- Versioned GitHub Releases and SHA-256 checksums.
- Code signing when a signing certificate is available.

## Release gate

A successful Servo compile alone is not an STGR Browser release. The release gate requires the branded native shell, browser navigation, working web content, a clean-machine smoke test, and packaged runtime dependencies.
