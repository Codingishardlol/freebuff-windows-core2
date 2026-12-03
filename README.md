# Freebuff for Windows x64 (Penryn / Core 2)

Unofficial Windows x64 build of **Freebuff 0.2.38** for Intel Core 2 CPUs with SSE4.1 but no SSE4.2, POPCNT or AVX — for example the Intel Core 2 Quad Q9550.

Stock Freebuff binaries are built with Bun targeting Nehalem/Haswell and can crash with `0xC000001D` on Penryn. This build embeds the Penryn Bun **1.4.4** runtime.

## Test build

Download both files from the [freebuff-0.2.38-penryn-test release](https://github.com/Codingishardlol/freebuff-windows-core2/releases/tag/freebuff-0.2.38-penryn-test):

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

If `--version` works, try a small task in a test project.

## Build details

- Source: `CodebuffAI/freebuff` `main`
- `FREEBUFF_MODE=true`
- `OVERRIDE_TARGET=bun-windows-x64`
- `BUN_COMPILE_EXECUTABLE_PATH` = Penryn Bun 1.4.4
- Output: `freebuff.exe` + `tree-sitter.wasm`

## Limits

- This is a community test build, not an official Freebuff release.
- It still uses Freebuff's account, quota and ad-supported service; nothing is bypassed.
- Do not run `freebuff update` or the official installer on this copy — it may replace the Penryn runtime with a stock build.
- Windows may warn because the binary is unsigned.
