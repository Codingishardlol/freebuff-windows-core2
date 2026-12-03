# Freebuff for Windows x64 (Penryn / Core 2)

Unofficial Windows x64 build of **Freebuff 0.2.38** for Intel Core 2 CPUs with SSE4.1 but no SSE4.2, POPCNT or AVX — for example the Intel Core 2 Quad Q9550.

Stock Freebuff binaries are built with Bun targeting Nehalem/Haswell and can crash with `0xC000001D` on Penryn. This build embeds the Penryn Bun **1.4.4** runtime.

## Install

Run this in PowerShell:

```powershell
irm https://raw.githubusercontent.com/Codingishardlol/freebuff-windows-core2/main/install.ps1 | iex
```

The installer downloads both files from the [test release](https://github.com/Codingishardlol/freebuff-windows-core2/releases/tag/freebuff-0.2.38-penryn-test2), verifies their SHA-256 hashes, checks the WebAssembly file, runs `freebuff --version` and `freebuff --help` to prove the Penryn runtime starts, installs to `%LOCALAPPDATA%\core2\freebuff`, and adds that folder to your user PATH.

Then open a **new** PowerShell window and run:

```powershell
freebuff
```

The installer cannot open the interactive TUI. If the checks pass, run `freebuff` and try a small task in a test project.

### Manual install

Download both files from the [test release](https://github.com/Codingishardlol/freebuff-windows-core2/releases/tag/freebuff-0.2.38-penryn-test2):

- `freebuff.exe`
- `tree-sitter.wasm`

Put them in the same folder:

```powershell
mkdir "$env:LOCALAPPDATA\core2\freebuff" -Force
cd "$env:LOCALAPPDATA\core2\freebuff"
```

Then run:

```powershell
.\freebuff.exe --version
.\freebuff.exe
```

## Build details

- Source: `CodebuffAI/freebuff` `main`
- `FREEBUFF_MODE=true`
- `OVERRIDE_TARGET=bun-windows-x64`
- `BUN_COMPILE_EXECUTABLE_PATH` = Penryn Bun 1.4.4
- Freebuff's official public `NEXT_PUBLIC_*` client configuration baked in
- Output: `freebuff.exe` + `tree-sitter.wasm`

## Limits

- This is a community test build, not an official Freebuff release.
- It still uses Freebuff's account, quota and ad-supported service; nothing is bypassed.
- The installer verifies that the binary starts, not the interactive TUI. Run `freebuff` and try a small task after installing.
- Do not run `freebuff update` or the official installer on this copy — it may replace the Penryn runtime with a stock build.
- If the official Freebuff launcher is installed, remove it or make sure `%LOCALAPPDATA%\core2\freebuff` comes first on PATH.
- Windows may warn because the binary is unsigned.
