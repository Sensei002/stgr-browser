# Windows x64 build

## Supported initial environment

- Windows 10/11 x64.
- Visual Studio 2022 C++ build tools (MSVC v143).
- Windows 10/11 SDK 10.0.19041 or newer.
- C++ ATL for the latest v143 tools.
- The Rust MSVC toolchain pinned by the Servo revision.
- Python 3.11 and `uv`.
- LLVM/Clang 20.1.
- Git and Git LFS.

Servo's requirements can change. Consult the [official Servo Windows build guide](https://book.servo.org/building/windows.html) before changing the CI image or toolchain.

## Local build

1. Install the Visual Studio components above, Git LFS, Python 3.11, `uv`, and LLVM/Clang 20.1.
2. Clone STGR Browser and read the exact commit from `engine/servo.lock`.
3. Clone Servo into a sibling `servo` directory and check out that exact commit:

```powershell
git clone https://github.com/servo/servo.git servo
cd servo
git checkout <commit-from-engine-servo-lock>
git lfs pull
cd ..
```

4. Apply STGR's native-shell branding and new-tab resources:

```powershell
.\scripts\apply-patches.ps1 -EnginePath servo
```

5. From the Servo source directory, fetch dependencies, bootstrap GStreamer, and build the release shell:

```powershell
cd servo
.\mach fetch
.\mach bootstrap-gstreamer
.\mach build --locked --profile release
```

The desktop shell is expected at `target/release/servoshell.exe`. The application also requires Servo's `resources` tree, `components/default-resources/resources` (installed as `resources/named_resources`), and runtime DLL dependencies. Do not distribute the executable by itself.

## Windows-specific notes

- Servo's SpiderMonkey build has documented 8.3 filename-generation requirements on Windows. The CI job enables this before fetching/building.
- Use the MSVC x64 target, not GNU.
- The pinned Servo source includes its own Python and LLVM setup actions; CI uses those actions and the Servo `.python-version` file.
- The STGR theme affects browser chrome only. It must not recolor arbitrary web pages.
- The CI portable ZIP is a development artifact. A clean-machine runtime test is still required before calling it a user-ready release.
