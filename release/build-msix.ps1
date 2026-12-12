# Run from a Windows machine with the Windows SDK and the Windows package prerequisites.
[CmdletBinding()]
param([string]$ToolchainDirectory)

$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
$makeAppx = Get-Command MakeAppx.exe -ErrorAction SilentlyContinue
if ($makeAppx) {
    $sdkTool = $makeAppx.Source
} else {
    $sdkTool = Get-ChildItem "${env:ProgramFiles(x86)}\Windows Kits\10\bin\*\x64\MakeAppx.exe" -ErrorAction SilentlyContinue |
        Sort-Object { [version]$_.Directory.Parent.Name } -Descending |
        Select-Object -First 1 -ExpandProperty FullName
}
if (!$sdkTool) { throw 'Install MakeAppx.exe from the Windows SDK.' }

$tempRoot = (Get-Item -LiteralPath ([IO.Path]::GetTempPath())).FullName
$workPath = Join-Path $tempRoot ([guid]::NewGuid().ToString())
$work = New-Item -ItemType Directory -Path $workPath
Push-Location $root
try {
    $version = python -c 'import tomllib; print(tomllib.load(open("Cargo.toml", "rb"))["workspace"]["package"]["version"])'
    if ($LASTEXITCODE -ne 0 -or $version -notmatch '^\d+\.\d+\.\d+$') { throw 'Expected a stable Cargo version.' }
    $arguments = @('release/package.py', 'windows', '--output', $work.FullName)
    if ($ToolchainDirectory) { $arguments += @('--toolchain-directory', $ToolchainDirectory) }
    python @arguments
    if ($LASTEXITCODE -ne 0) { throw 'Windows package build failed.' }

    $zip = Get-Item "$work\TruckCraft-*-Windows-x64.zip"
    $stage = Join-Path $work 'package'
    Expand-Archive -LiteralPath $zip.FullName -DestinationPath $stage
    [xml]$manifest = Get-Content -Raw -LiteralPath "$PSScriptRoot\AppxManifest.xml"
    $manifest.Package.Identity.Version = "$version.0"
    $manifest.Save("$stage\AppxManifest.xml")

    Add-Type -AssemblyName System.Drawing
    $assets = New-Item -ItemType Directory -Path "$stage\Assets"
    $icon = [System.Drawing.Image]::FromFile("$root\docs\brand\truckcraft-icon.png")
    try {
        $sizes = @{ StoreLogo = 50; Square44x44Logo = 44; Square150x150Logo = 150 }
        foreach ($name in $sizes.Keys) {
            $size = $sizes[$name]
            $bitmap = [System.Drawing.Bitmap]::new($icon, $size, $size)
            try {
                $bitmap.Save("$assets\$name.png", [System.Drawing.Imaging.ImageFormat]::Png)
            } finally { $bitmap.Dispose() }
        }
    } finally { $icon.Dispose() }

    $name = "TruckCraft-$version-x64.msix"
    & $sdkTool pack /d $stage /p "$work\$name" /o
    if ($LASTEXITCODE -ne 0) { throw 'MakeAppx failed.' }
    New-Item -ItemType Directory -Path "$root\dist" -Force | Out-Null
    Move-Item -LiteralPath "$work\$name" -Destination "$root\dist\$name" -Force
    Get-FileHash -LiteralPath "$root\dist\$name" -Algorithm SHA256
} finally {
    Pop-Location
    if ((Resolve-Path -LiteralPath $work.FullName).Path -eq $workPath) {
        Remove-Item -LiteralPath $work.FullName -Recurse -Force
    }
}
