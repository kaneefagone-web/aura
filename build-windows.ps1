$ErrorActionPreference = 'Stop'

# Build a portable x64 release. Run from a Windows 11 PowerShell terminal.
cargo build --release

$dist = Join-Path $PSScriptRoot 'dist'
New-Item -ItemType Directory -Force $dist | Out-Null
Copy-Item (Join-Path $PSScriptRoot 'target/release/aura-player.exe') (Join-Path $dist 'AURA-Player.exe') -Force

$mpv = Join-Path $PSScriptRoot 'mpv.exe'
if (-not (Test-Path $mpv)) {
    $candidate = Get-Command mpv.exe -ErrorAction SilentlyContinue
    if ($candidate) { $mpv = $candidate.Source }
}
if (-not (Test-Path $mpv)) {
    throw 'mpv.exe not found. Put a Windows x64 mpv.exe in the project folder or add it to PATH.'
}
Copy-Item $mpv (Join-Path $dist 'mpv.exe') -Force

@'
AURA Player portable build
--------------------------
Run AURA-Player.exe. Keep mpv.exe in this same folder.
No installer is required.
'@ | Set-Content (Join-Path $dist 'README.txt') -Encoding UTF8

$zip = Join-Path $PSScriptRoot 'AURA-Player-Windows-x64-Portable.zip'
if (Test-Path $zip) { Remove-Item $zip -Force }
Compress-Archive -Path (Join-Path $dist '*') -DestinationPath $zip -Force
Write-Host "Portable package created: $zip"
