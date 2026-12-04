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
    throw "Missing $Name. Install the prerequisite listed in README.md."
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
$staging = Join-Path $Destination "staging"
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
    Run $git @("-c","core.longpaths=true","submodule","update","--init","--recursive","--jobs","$Jobs")
    Write-Host "[3/5] Configuring Windows x64 with networking and Archipelago enabled..."
    $vcpkg = Join-Path $build "vcpkg"
    Run $cmake @("-S",$source,"-B",$build,"-G","Visual Studio 17 2022","-T","v143","-A","x64","-DCMAKE_BUILD_TYPE=Release","-DSKIP_NETWORKING=OFF","-DBUILD_ARCHIPELAGO=ON","-DPython3_EXECUTABLE=$python","-DVCPKG_ROOT=$vcpkg")
    Write-Host "[4/5] Building custom port assets and Release executable..."
    Run $cmake @("--build",$build,"--config","Release","--target","Generate2ShipOtr","--parallel","$Jobs")
    Run $cmake @("--build",$build,"--config","Release","--parallel","$Jobs")
    Write-Host "[5/5] Packaging the Windows build..."
    Run $cmake @("--install",$build,"--config","Release","--component","2s2h","--prefix",$staging)
    $requiredFiles = @("2ship.exe", "2ship.o2r", "gamecontrollerdb.txt", "assets/Config_N64_US.xml", "assets/Config_GC_US.xml")
    foreach ($file in $requiredFiles) {
        $item = Get-Item -LiteralPath (Join-Path $staging $file)
        if ($item.PSIsContainer -or $item.Length -eq 0) { throw "Invalid package file: $file" }
    }

    $licenses = Join-Path $staging "licenses"
    New-Item -ItemType Directory -Path $licenses | Out-Null
    Copy-Item -LiteralPath (Join-Path $source "LICENSE") -Destination (Join-Path $licenses "2Ship2Harkinian.txt")
    $submodules = @("libultraship", "OTRExporter", "ZAPDTR", "subprojects/apclientpp", "subprojects/asio/asio", "subprojects/valijson", "subprojects/websocketpp", "subprojects/wswrap")
    $dependencyDirs = @($submodules | ForEach-Object { Get-Item -LiteralPath (Join-Path $source $_) })
    $dependencyDirs += Get-ChildItem -Path "$build/_deps/*-src" -Directory
    foreach ($dependency in $dependencyDirs) {
        Get-ChildItem -LiteralPath $dependency.FullName -File |
            Where-Object Name -Match '^(COPYING|LICEN[CS]E|NOTICE)([._].+)?$' |
            ForEach-Object {
                $notice = "$($dependency.Name)-$($_.Name).txt"
                Copy-Item -LiteralPath $_.FullName -Destination (Join-Path $licenses $notice)
            }
    }
    Get-ChildItem -Path "$vcpkg/installed/x64-windows-static/share/*/copyright" -File |
        ForEach-Object {
            Copy-Item -LiteralPath $_.FullName -Destination (Join-Path $licenses "vcpkg-$($_.Directory.Name).txt")
        }

    Copy-Item -LiteralPath (Join-Path $PSScriptRoot "README.md") -Destination (Join-Path $staging "2Ship-Anchor-Mouse.txt")
    New-Item -ItemType Directory -Path $package | Out-Null
    $archiveName = "2Ship-Anchor-Mouse-Win64.zip"
    $archive = Join-Path $package $archiveName
    $packageFiles = Get-ChildItem -LiteralPath $staging | Where-Object Name -NE "debug"
    Compress-Archive -LiteralPath $packageFiles.FullName -DestinationPath $archive
    $hash = (Get-FileHash -LiteralPath $archive -Algorithm SHA256).Hash.ToLowerInvariant()
    "$hash  $archiveName" | Set-Content -LiteralPath (Join-Path $package "SHA256SUMS.txt") -Encoding ascii
    Write-Host "Built $archive"
    Write-Host "SHA-256 $hash"
}
finally { Pop-Location }
