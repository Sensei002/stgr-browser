# Windows x64 build

## Supported initial environment

- Windows 10/11 x64.
- Visual Studio 2022 C++ build tools (MSVC v143).
- Windows 10/11 SDK 10.0.19041 or newer.
- C++ ATL for the latest v143 tools.
- Rust MSVC toolchain.
- Python and `uv`.
- Git and Git LFS.

Servo's requirements can change. Consult the [official Servo Windows build guide](https://book.servo.org/building/windows.html) before changing the CI image or toolchain.

## Local build

1. Install the Visual Studio components above.
2. Install the Servo revision's exact Rust toolchain from `rust-toolchain.toml` using rustup, with the x86_64 MSVC target.
3. Install Python 3.11, `uv`, LLVM/Clang 20.1, and Git.
4. Clone STGR Browser.
5. Read the pinned commit from `engine/servo.lock`.
6. Check out that exact Servo revision and initialize any required large-file dependencies.
7. From the Servo source root, run:

```powershell
.\mach bootstrap
.\mach build --release
```

The expected upstream shell executable is produced under Servo's release target directory. Confirm the exact artifact name for the pinned Servo revision before packaging.

## Windows-specific notes

- Servo's SpiderMonkey build has documented 8.3 filename-generation requirements on Windows. CI should check and enable this before bootstrapping when the runner supports it.
- Use the MSVC x64 target, not GNU.
- Do not assume the upstream shell executable is already an STGR-branded browser.
- A clean-machine runtime test is required before publishing a portable package.
