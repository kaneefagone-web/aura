# AURA Player

A minimal macOS-inspired media player shell for Windows 11, written in Rust.

## Portable Windows x64 build

The portable output is a ZIP containing `AURA-Player.exe`, `mpv.exe`, and a short README. No installer is used. Keep both EXE files in the same folder; the app automatically prefers the bundled `mpv.exe`.

### Build locally on Windows 11

1. Install Rust stable with the MSVC toolchain: https://rustup.rs/
2. Install Visual Studio Build Tools 2022 with **Desktop development with C++**.
3. Obtain a Windows x64 `mpv.exe` and place it in this project folder (or make it available on `PATH`).
4. Open PowerShell in this folder and run:

```powershell
.\build-windows.ps1
```

The result will be `AURA-Player-Windows-x64-Portable.zip`.

### Build using GitHub Actions

Push this folder to a GitHub repository, then open **Actions → Build Windows portable package → Run workflow**. The workflow builds on a Windows runner and uploads the portable ZIP as an artifact. It also runs automatically for tags beginning with `v`.

## Playback architecture

This prototype uses mpv as a separate playback window and AURA as the minimalist control/queue interface. mpv supplies broad codec and container support.
