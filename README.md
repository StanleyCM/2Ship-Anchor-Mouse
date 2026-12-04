# 2Ship Anchor + Mouse

**[English](#english) · [Español](#español)**

## English

Play **Majora’s Mask on Windows with mouse free look and Anchor multiplayer in the same session**. This is an unofficial, experimental build.

Experimental integration of [Archi Alpha 0.12.0-AP](https://github.com/garrettjoecox/2ship2harkinian/releases/tag/0.12.0-AP) and [Mouse Camera Controls #922](https://github.com/2ship2harkinian/2ship2harkinian/pull/922).

### Download

Download `2Ship-Anchor-Mouse-Win64.zip` from [the Windows alpha release](https://github.com/StanleyCM/2Ship-Anchor-Mouse/releases/tag/v0.1.0-alpha). Compare the result of `Get-FileHash .\2Ship-Anchor-Mouse-Win64.zip -Algorithm SHA256` with `SHA256SUMS.txt` before extracting.

1. Extract the ZIP into a new folder.
2. Place a compatible, legally owned Majora's Mask ROM in that folder.
3. Run `2ship.exe` and accept the ROM prompt to generate the game data on first launch.
4. Press **Esc** to open the settings menu, then apply **Settings → Presets → PC Experience**. Check **Mouse Enabled** under **Settings → Controls** and **Free Look** under **Enhancements → Camera**.
5. Close the menu and press F2 to toggle mouse capture.

The ZIP includes the port's assets, controller database, and license notices. Running the game requires Windows 10 or 11 x64 and the compatible ROM.

The default keyboard layout uses **WASD** for movement, **X** for A, **C** for B, and **Space** for Start. Use **Settings → Controls → Popout Bindings Window** to configure keyboard and mouse buttons.

### Build

Windows 10/11 x64 with Git, Python 3, CMake 3.26+, and Visual Studio 2022 with the C++ desktop workload (MSVC v143 and Windows SDK).

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\Compilar-2Ship.ps1
```

The script fetches the pinned base commit, applies the integration patch and initializes the upstream submodules. It builds the Release x64 executable and generates `2ship.o2r` with networking and Archipelago enabled. The `package` folder in the destination contains the ZIP and SHA-256 checksum. GitHub Actions uploads these files as a build artifact. Releases are published after gameplay testing.

The pinned `0.12.0-AP` source commit reports `Archi Alpha (0.11.0)` inside the game. Use the GitHub release tag to identify this integration's version.

### Multiplayer and testing

The alpha release reports that two players could see each other in South Clock Town while mouse free look and bow aiming worked with Anchor connected. The Archipelago settings menu was checked; a full Archipelago session was not verified in those release notes.

1. Start a game and check camera movement, sensitivity, and first-person aiming with mouse capture active.
2. From the file selection screen, open **Network → Anchor**. Use the same server, Room ID, and Team ID in two installations. Enable Anchor and load the same area to check that the players can see each other and still move the camera.
3. Open **Network → Archipelago** to check that its settings load. Disable Anchor item syncing if using Anchor and Archipelago in the same session.

### Credits

All source changes come from the upstream 2Ship community, including garrettjoecox and lightmanLP. This repository provides a patch and build automation for personal experimentation, not an official release. Respect the original project and dependency licenses. No copyrighted game ROM is distributed.

## Español

Juega **Majora’s Mask en Windows con cámara libre usando el mouse y multijugador mediante Anchor en la misma sesión**. Esta es una versión no oficial y experimental.

Integra [Archi Alpha 0.12.0-AP](https://github.com/garrettjoecox/2ship2harkinian/releases/tag/0.12.0-AP) con [Mouse Camera Controls #922](https://github.com/2ship2harkinian/2ship2harkinian/pull/922).

### Descarga e instalación

Descarga `2Ship-Anchor-Mouse-Win64.zip` desde [la versión alfa para Windows](https://github.com/StanleyCM/2Ship-Anchor-Mouse/releases/tag/v0.1.0-alpha). Antes de extraerlo, compara el resultado de `Get-FileHash .\2Ship-Anchor-Mouse-Win64.zip -Algorithm SHA256` con `SHA256SUMS.txt`.

1. Extrae el ZIP en una carpeta nueva.
2. Coloca allí una ROM compatible de Majora’s Mask de una copia que poseas legalmente.
3. Ejecuta `2ship.exe` y confirma la solicitud de la ROM para generar los datos del juego en el primer inicio.
4. Pulsa **Esc** y aplica **Settings → Presets → PC Experience**. Verifica **Mouse Enabled** en **Settings → Controls** y **Free Look** en **Enhancements → Camera**.
5. Cierra el menú y pulsa **F2** para capturar o liberar el mouse.

El ZIP incluye los recursos del port, la base de datos de mandos y los avisos de licencia. Necesitas **Windows 10 u 11 de 64 bits** y tu propia ROM compatible. El ZIP no incluye la ROM.

Con los controles predeterminados, usa **WASD** para moverte, **X** para A, **C** para B y **Espacio** para Start. Para cambiar las asignaciones, abre **Settings → Controls → Popout Bindings Window**.

### Compilación

Necesitas Windows 10/11 x64, Git, Python 3, CMake 3.26 o posterior y Visual Studio 2022 con la carga de trabajo **Desarrollo para el escritorio con C++** (MSVC v143 y Windows SDK).

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\Compilar-2Ship.ps1
```

El script descarga el commit base fijado, aplica el parche de integración e inicializa los submódulos del proyecto original. Compila el ejecutable Release x64 y genera `2ship.o2r` con red y Archipelago habilitados. La carpeta `package` del destino contiene el ZIP y su suma de verificación SHA-256. GitHub Actions sube estos archivos como artefactos de compilación. Las versiones se publican después de probarlas en el juego.

Aunque el commit base corresponde a `0.12.0-AP`, el juego muestra `Archi Alpha (0.11.0)`. Usa la etiqueta de la release de GitHub para identificar la versión de esta integración.

### Multijugador y pruebas

Las notas de la alfa indican que dos jugadores pudieron verse en South Clock Town y que la cámara libre y el apuntado con arco funcionaron con Anchor conectado. De Archipelago se comprobó que abre su menú; las notas no confirman una partida completa.

1. Inicia una partida y prueba la cámara, la sensibilidad y el apuntado en primera persona con el mouse capturado.
2. En la pantalla de selección de partida, abre **Network → Anchor**. En ambas instalaciones usa el mismo servidor, **Room ID** y **Team ID**. Activa Anchor y entra en la misma zona para comprobar que ambos jugadores se ven y pueden mover la cámara.
3. Abre **Network → Archipelago** para comprobar que carga su configuración. Si usas Anchor y Archipelago en la misma sesión, desactiva la sincronización de objetos de Anchor.

### Créditos

Los cambios originales proceden de la comunidad de 2Ship, incluidos garrettjoecox y lightmanLP. Este repositorio proporciona un parche y automatización de compilación para experimentar; no es una versión oficial. Respeta las licencias del proyecto original y sus dependencias. No se distribuyen ROMs del juego.
