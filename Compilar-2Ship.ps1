param(
    [string]$Destination = (Join-Path $PSScriptRoot "2Ship-Anchor-Mouse"),
    [ValidateRange(1,32)][int]$Jobs = 4
)
$ErrorActionPreference = "Stop"
function Run([string]$Exe, [string[]]$Arguments) {
    & $Exe @Arguments
    if ($LASTEXITCODE -ne 0) { throw "$Exe failed with exit code $LASTEXITCODE" }
}
function Find-Tool([string]$Name, [string[]]$Candidates) {
    $command = Get-Command $Name -ErrorAction SilentlyContinue
    if ($command) { return $command.Source }
    foreach ($candidate in $Candidates) {
        if ($candidate -and (Test-Path -LiteralPath $candidate)) { return $candidate }
    }
    throw "Missing $Name. Install the prerequisite listed in README.txt."
}
$git = Find-Tool "git.exe" @("$env:ProgramFiles\Git\cmd\git.exe")
$vswhere = "${env:ProgramFiles(x86)}\Microsoft Visual Studio\Installer\vswhere.exe"
$vsInstall = $null
if (Test-Path -LiteralPath $vswhere) {
    $vsInstall = & $vswhere -latest -version "[17.0,18.0)" -products '*' -requires Microsoft.VisualStudio.Component.VC.Tools.x86.x64 -property installationPath | Select-Object -First 1
}
if (-not $vsInstall) {
    throw "Missing Visual Studio 2022 C++ tools (Desktop development with C++, MSVC v143 and Windows SDK)."
}
$cmake = Find-Tool "cmake.exe" @("$env:ProgramFiles\CMake\bin\cmake.exe", "$vsInstall\Common7\IDE\CommonExtensions\Microsoft\CMake\CMake\bin\cmake.exe")
$cpack = Join-Path (Split-Path -Parent $cmake) "cpack.exe"
if (!(Test-Path -LiteralPath $cpack)) { throw "CPack is missing." }
$python = Find-Tool "python.exe" @()
Run $python @("--version")
Run $cmake @("--version")
$patch = Join-Path $PSScriptRoot "2ship-anchor-mouse.patch"
if (!(Test-Path -LiteralPath $patch)) { throw "Patch not found next to the script." }
$Destination = [System.IO.Path]::GetFullPath($Destination)
if (Test-Path -LiteralPath $Destination) {
    throw "Destination already exists. Select a new folder to avoid overwriting anything: -Destination C:\2Ship-Combined-New"
}
New-Item -ItemType Directory -Path $Destination | Out-Null
$source = Join-Path $Destination "source"
$build = Join-Path $Destination "build"
$package = Join-Path $Destination "package"
$base = "9f5f1da7081ce0866c61f8059016322a62060582"
Write-Host "[1/5] Downloading the exact Archi Alpha 0.12.0-AP source..."
Run $git @("-c","core.longpaths=true","clone","--depth","1","--branch","0.12.0-AP","https://github.com/garrettjoecox/2ship2harkinian.git",$source)
Push-Location $source
try {
    $actual = (& $git rev-parse HEAD).Trim()
    if ($LASTEXITCODE -ne 0 -or $actual -ne $base) { throw "Unexpected base commit: $actual" }
    Run $git @("config","core.longpaths","true")
    Run $git @("apply","--check",$patch)
    Run $git @("apply",$patch)
    Run $git @("diff","--check")
    Write-Host "[2/5] Downloading exact upstream submodules..."
    Run $git @("-c","core.longpaths=true","submodule","update","--init","--recursive")
    Write-Host "[3/5] Configuring Windows x64 with networking and Archipelago enabled..."
    Run $cmake @("-S",$source,"-B",$build,"-G","Visual Studio 17 2022","-T","v143","-A","x64","-DCMAKE_BUILD_TYPE=Release","-DSKIP_NETWORKING=OFF","-DBUILD_ARCHIPELAGO=ON","-DPython3_EXECUTABLE=$python")
    Write-Host "[4/5] Building custom port assets and Release executable..."
    Run $cmake @("--build",$build,"--config","Release","--target","Generate2ShipOtr","--parallel","$Jobs")
    Run $cmake @("--build",$build,"--config","Release","--parallel","$Jobs")
    Write-Host "[5/5] Packaging the Windows build..."
    New-Item -ItemType Directory -Path $package | Out-Null
    Push-Location $build
    try { Run $cpack @("-G","ZIP","-C","Release","-B",$package) }
    finally { Pop-Location }
    $archives = @(Get-ChildItem -LiteralPath $package -Filter "*.zip" -File)
    if ($archives.Count -eq 0) { throw "No distributable ZIP was created." }
    $archives | Select-Object FullName, Length | Format-Table -AutoSize
    Write-Host "Build completed. Extract a ZIP into a separate game folder and test both features."
}
finally { Pop-Location }
