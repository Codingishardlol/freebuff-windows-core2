# Installs the Penryn (Core 2) test build of Freebuff 0.2.38.
# Usage: irm https://raw.githubusercontent.com/Codingishardlol/freebuff-windows-core2/main/install.ps1 | iex
$ErrorActionPreference = "Stop"

if (-not [Environment]::Is64BitOperatingSystem) {
    throw "This build requires 64-bit Windows."
}

$running = Get-Process -Name "freebuff" -ErrorAction SilentlyContinue
if ($running) {
    throw "Freebuff is running. Close it, then run the installer again."
}

$tag = "freebuff-0.2.38-penryn-test2"
$base = "https://github.com/Codingishardlol/freebuff-windows-core2/releases/download/$tag"
$dir = Join-Path $env:LOCALAPPDATA "core2\freebuff"
New-Item -ItemType Directory -Force $dir | Out-Null

$files = [ordered]@{
    "freebuff.exe"     = "40bb3caabdd492113deb0bb35994267622604155f21bbd27297dacd78abd6eb0"
    "tree-sitter.wasm" = "f38dcc4b43b818f9a0785bc1c6d5611a75ac4cdd428ff3f02757c34ca4e46d7f"
}

try {
    [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
} catch {}

$oldProgress = $ProgressPreference
$ProgressPreference = "SilentlyContinue"
try {
    foreach ($name in $files.Keys) {
        $dest = Join-Path $dir $name
        Write-Host "Downloading $name ..."
        Invoke-WebRequest -Uri "$base/$name" -OutFile $dest -UseBasicParsing
        Unblock-File -Path $dest -ErrorAction SilentlyContinue
        $hash = (Get-FileHash -Path $dest -Algorithm SHA256).Hash.ToLower()
        if ($hash -ne $files[$name]) {
            throw "SHA-256 mismatch for $name`n  expected $($files[$name])`n  actual   $hash"
        }
    }
} finally {
    $ProgressPreference = $oldProgress
}

Write-Host ""
Write-Host "Testing the downloaded files ..."

$fb = Join-Path $dir "freebuff.exe"
$wasm = Join-Path $dir "tree-sitter.wasm"

$bytes = [IO.File]::ReadAllBytes($wasm)
if ($bytes.Length -lt 4 -or $bytes[0] -ne 0x00 -or $bytes[1] -ne 0x61 -or $bytes[2] -ne 0x73 -or $bytes[3] -ne 0x6d) {
    throw "tree-sitter.wasm is not a valid WebAssembly module."
}
Write-Host "tree-sitter.wasm: OK"

$version = (& $fb --version 2>&1 | Out-String).Trim()
if ($LASTEXITCODE -ne 0 -or $version -notmatch "0\.2\.38") {
    throw "freebuff.exe --version failed (exit $LASTEXITCODE): $version"
}
Write-Host "freebuff --version: $version"

$help = (& $fb --help 2>&1 | Out-String)
if ($LASTEXITCODE -ne 0 -or $help -notmatch "Freebuff") {
    throw "freebuff.exe --help failed (exit $LASTEXITCODE):`n$help"
}
Write-Host "freebuff --help: OK"

$userPath = [Environment]::GetEnvironmentVariable("Path", "User")
if (-not $userPath) { $userPath = "" }
$parts = @($userPath -split ";" | Where-Object { $_ -ne "" })
$already = $parts | Where-Object { $_.TrimEnd("\") -ieq $dir.TrimEnd("\") }
if (-not $already) {
    $newPath = (@($parts) + $dir) -join ";"
    [Environment]::SetEnvironmentVariable("Path", $newPath, "User")
    Write-Host "Added $dir to the user PATH."
} else {
    Write-Host "$dir is already on the user PATH."
}

Write-Host ""
Write-Host "Installed to $dir"
Write-Host "Open a NEW PowerShell window, then run: freebuff"
Write-Host ""
Write-Host "This is a test build. Do not run the official Freebuff installer or 'freebuff update' over it."
Write-Host "If 'freebuff' starts the official launcher instead, remove the npm global package or put $dir first on PATH."
