# Architecture

## Product decisions

- Product: STGR Browser.
- First platform: Windows x64.
- Primary language: Rust.
- Engine: Servo.
- Browser chrome: native Rust UI, based on the egui/winit technology already used by Servo's desktop shell.
- No Chromium, Electron, Tauri, WebView2, or embedded Edge dependency.
- Web content is rendered by Servo; the STGR theme applies to browser chrome, not arbitrary website content.

## High-level design

```text
STGR Browser (native Rust application)
  ├── Browser chrome
  │    ├── Tabs and tab strip
  │    ├── Address/search bar
  │    ├── Navigation controls
  │    ├── Menus and settings
  │    └── Bookmarks, history, downloads
  ├── Browser services
  │    ├── Profile and session storage
  │    ├── Cookie and permission controls
  │    └── Download and navigation coordination
  └── Servo
       ├── HTML / DOM
       ├── CSS and layout
       ├── JavaScript (SpiderMonkey)
       └── WebRender
```

## Integration approach

Use the existing Servo desktop shell as the starting point. First reproduce an unmodified Windows build. Then introduce STGR browser modules in small, reviewable steps, keeping Servo engine modifications separate from browser-chrome features.

The repository currently pins an upstream Servo baseline. It must be migrated to an STGR-owned Servo fork before long-lived engine customizations. See [engine integration](../engine/README.md).

## Initial module boundaries

The browser-specific modules should eventually cover:

- `browser/app`: application state and top-level shell.
- `browser/tabs`: tab model, selection, and lifecycle.
- `browser/navigation`: back, forward, reload, stop, and navigation state.
- `browser/address_bar`: URL parsing and search provider dispatch.
- `browser/bookmarks`: persistent bookmarks.
- `browser/history`: visit history and retention.
- `browser/downloads`: download list and destination handling.
- `browser/settings`: preferences, privacy, and appearance.
- `browser/session`: restore and save window/tab state.

These are planned boundaries, not existing implementation modules yet.
