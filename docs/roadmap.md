# Roadmap

## M0 — Repository and engine baseline

- [x] Initialize repository and branch policy.
- [x] Define STGR dark crimson / black / dark gold brand tokens.
- [x] Pin an exact Servo upstream revision.
- [x] Add native egui theme, STGR window title, and Windows product metadata edits.
- [x] Add guarded patch application and connect it to the Windows engine workflow.
- [x] Pass repository metadata and branding validation in GitHub Actions.
- [ ] Establish the STGR-owned Servo fork (create the fork at https://github.com/servo/servo/fork as Sensei002/servo, then update the lock file).
- [ ] Complete and verify the patched Windows x64 Servo build and portable ZIP in GitHub Actions.

## M1 — Native browser shell

Servo's desktop shell already provides the initial native window, tabs, address/search field, and back/forward/reload navigation. STGR is customizing that base rather than replacing its browser plumbing.

- [x] Create the STGR-branded new-tab page and local stylesheet.
- [x] Wire the new-tab resources into the pinned Servo build.
- [ ] Verify the branded start page and browser chrome in a runnable Windows build.
- [ ] Polish toolbar and tab-strip layout, labels, and STGR visual identity.
- [ ] Add a proper STGR application icon and branded window assets.
- [ ] Verify stop/loading/navigation status behavior and keyboard shortcuts.
- [ ] Keep site rendering independent of the browser-chrome theme.

## M2 — Browser essentials

- [ ] Bookmarks and browsing history.
- [ ] Downloads manager.
- [ ] Session restore.
- [ ] Search engine configuration.
- [ ] Basic profiles and private windows.

## M3 — Privacy and compatibility

- [ ] Cookie and site-permission controls.
- [ ] Tracker/ad-blocking foundation.
- [ ] Media playback and audio testing.
- [ ] Website compatibility test set.
- [ ] Performance and memory profiling.

## M4 — Distribution

- [ ] Portable Windows ZIP with all runtime dependencies.
- [ ] Clean-machine installation/runtime tests.
- [ ] Installer and upgrade/uninstall tests.
- [ ] Versioned GitHub Releases and SHA-256 checksums.
- [ ] Code signing when a signing certificate is available.

## Release gate

A successful Servo compile alone is not an STGR Browser release. The release gate requires the branded native shell, browser navigation, working web content, a clean-machine smoke test, and packaged runtime dependencies.
