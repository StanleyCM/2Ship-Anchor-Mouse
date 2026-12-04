# 2Ship Anchor + Mouse

Experimental integration of [Archi Alpha 0.12.0-AP](https://github.com/garrettjoecox/2ship2harkinian/releases/tag/0.12.0-AP) and [Mouse Camera Controls #922](https://github.com/2ship2harkinian/2ship2harkinian/pull/922).

## Download

Download `2Ship-Anchor-Mouse-Win64.zip` from [Releases](https://github.com/StanleyCM/2Ship-Anchor-Mouse/releases). Compare the result of `Get-FileHash .\2Ship-Anchor-Mouse-Win64.zip -Algorithm SHA256` with `SHA256SUMS.txt` before extracting.

1. Extract the ZIP into a new folder.
2. Place a compatible, legally owned Majora's Mask ROM in that folder.
3. Run `2ship.exe` and accept the ROM prompt to generate the game data on first launch.
4. Press **Esc** to open the settings menu, then apply **Settings → Presets → PC Experience**. Check **Mouse Enabled** under **Settings → Controls** and **Free Look** under **Enhancements → Camera**.
5. Close the menu and press F2 to toggle mouse capture.

The ZIP includes the port's assets, controller database, and license notices. Running the game requires Windows 10 or 11 x64 and the compatible ROM.

The default keyboard layout uses **WASD** for movement, **X** for A, **C** for B, and **Space** for Start. Use **Settings → Controls → Popout Bindings Window** to configure keyboard and mouse buttons.

## Build

Windows 10/11 x64 with Git, Python 3, CMake 3.26+, and Visual Studio 2022 with the C++ desktop workload (MSVC v143 and Windows SDK).

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\Compilar-2Ship.ps1
```

The script fetches the pinned base commit, applies the integration patch and initializes the upstream submodules. It builds the Release x64 executable and generates `2ship.o2r` with networking and Archipelago enabled. The `package` folder in the destination contains the ZIP and SHA-256 checksum. GitHub Actions uploads these files as a build artifact. Releases are published after gameplay testing.

The pinned `0.12.0-AP` source commit reports `Archi Alpha (0.11.0)` inside the game. Use the GitHub release tag to identify this integration's version.

## Test

1. Start a game and check camera movement, sensitivity, and first-person aiming with mouse capture active.
2. From the file selection screen, open **Network → Anchor**. Use the same server, Room ID, and Team ID in two installations. Enable Anchor and load the same area to check that the players can see each other and still move the camera.
3. Open **Network → Archipelago** to check that its settings load. Disable Anchor item syncing if using Anchor and Archipelago in the same session.

## Credits

All source changes come from the upstream 2Ship community, including garrettjoecox and lightmanLP. This repository provides a patch and build automation for personal experimentation, not an official release. Respect the original project and dependency licenses. No copyrighted game ROM is distributed.
 
