# 2Ship Anchor + Mouse

Experimental integration of [Archi Alpha 0.12.0-AP](https://github.com/garrettjoecox/2ship2harkinian/releases/tag/0.12.0-AP) and [Mouse Camera Controls #922](https://github.com/2ship2harkinian/2ship2harkinian/pull/922).

## Download

Check **Releases** for the automated Windows x64 builds. Use the ZIP and verify its SHA-256 checksum. Releases are marked experimental: a successful build does not guarantee gameplay or network stability. No ROM or save files are included.

## Build

Windows 10/11 x64 with Git, Python 3, CMake 3.26+, and Visual Studio 2022 with the C++ desktop workload (MSVC v143 and Windows SDK).

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\Compilar-2Ship.ps1
```

The script fetches a pinned base commit, validates/applies the integration patch, initializes upstream submodules, builds with networking and Archipelago enabled, and packages a Release ZIP in the new destination.

## Test

1. Extract the built ZIP into a new game directory.
2. Use your legally owned compatible Majora's Mask ROM to generate the required data.
3. Press F1, enable **Settings → Controls → Mouse Enabled**, and enable **Enhancements → Camera → Free Look** (or apply **Settings → Presets → PC Experience**).
4. Close the menu and press F2 if mouse capture is not active.
5. Open **Network → Anchor** and join the same room as another player using the same build.

The original Anchor limitations remain. The integration patch was checked against the exact upstream tag; Windows compilation, gameplay, and multiplayer tests must still be verified.

## Credits

All source changes come from the upstream 2Ship community, including garrettjoecox and lightmanLP. This repository provides a patch and build automation for personal experimentation, not an official release. Respect the original project and dependency licenses. No copyrighted game ROM is distributed.
 
