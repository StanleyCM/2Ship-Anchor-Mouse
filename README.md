# 2Ship Anchor + Mouse

**Majora’s Mask on PC: mouse free look and Anchor multiplayer in the same session.**  
**Majora’s Mask en PC: cámara libre con mouse y multijugador con Anchor en la misma partida.**

[English](#english) · [Español](#español) · [Release v0.1.0-alpha](https://github.com/StanleyCM/2Ship-Anchor-Mouse/releases/tag/v0.1.0-alpha)

| Platform / Plataforma | Build / Versión |
| --- | --- |
| Windows 10 / 11 · x64 | Unofficial experimental alpha / Alfa experimental no oficial |

---

## English

**[Download for Windows x64 (.zip)](https://github.com/StanleyCM/2Ship-Anchor-Mouse/releases/download/v0.1.0-alpha/2Ship-Anchor-Mouse-Win64.zip)** · [SHA-256 checksum](https://github.com/StanleyCM/2Ship-Anchor-Mouse/releases/download/v0.1.0-alpha/SHA256SUMS.txt) · [Release notes](https://github.com/StanleyCM/2Ship-Anchor-Mouse/releases/tag/v0.1.0-alpha)

This community build combines the mouse camera controls with Anchor networking for [2Ship2Harkinian](https://github.com/2ship2harkinian/2ship2harkinian), the PC port of Majora’s Mask. **No game ROM is included.** Use your own compatible copy. If needed, check it with the [upstream compatibility checker](https://2ship.equipment/).

### Quick start

1. Download the ZIP and `SHA256SUMS.txt`. Before extracting, run the command below in PowerShell from the download folder and compare the resulting hash with the checksum file.
2. Extract the ZIP to a fresh folder. Put your compatible ROM there, launch `2ship.exe`, and follow the first-run prompt to generate the game data.
3. Press **Esc** and apply **Settings → Presets → PC Experience**. Confirm **Mouse Enabled** under **Settings → Controls** and **Free Look** under **Enhancements → Camera**.
4. Close the menu and press **F2** to capture or release the mouse.

```powershell
Get-FileHash .\2Ship-Anchor-Mouse-Win64.zip -Algorithm SHA256
```

| Default controls | Action |
| --- | --- |
| **WASD** | Move Link |
| **X / C** | A / B |
| **Space** | Start |
| **Esc / F2** | Open settings / toggle mouse capture |

To remap controls, open **Settings → Controls → Popout Bindings Window**.

### Play together with Anchor

1. From the file selection screen on both PCs, open **Network → Anchor**.
2. Set the same **server**, **Room ID**, and **Team ID** on both copies, then enable Anchor.
3. Load the same area to check that you can see each other. If the mouse does not move the camera, double-check the two camera settings above and press **F2** after closing the menu.

### What was tested

| Feature | Scope of the alpha test |
| --- | --- |
| **Anchor multiplayer** | Two instances joined the same room and saw each other in South Clock Town. |
| **Mouse camera with Anchor** | Free look, bow aiming, sensitivity adjustment, and **F2** mouse capture were checked while Anchor was connected. |
| **Archipelago** | The settings menu opened. The release notes do not report a full Archipelago session. |

If you try Anchor and Archipelago together, disable Anchor item syncing. If you find a problem, [open an issue](https://github.com/StanleyCM/2Ship-Anchor-Mouse/issues) with the release tag, Windows version, and steps to reproduce it.

### Build from source

Requires Windows 10/11 x64, Git, Python 3, CMake 3.26+, and Visual Studio 2022 with **Desktop development with C++** (MSVC v143 and Windows SDK). From the repository root, run:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\Compilar-2Ship.ps1
```

The script fetches the pinned upstream commit, applies the integration patch, and initializes submodules. It builds the Release x64 executable and `2ship.o2r` with networking and Archipelago enabled. The ZIP and checksum are written to `package` and are also available as GitHub Actions build artifacts. The title screen may show `Archi Alpha (0.11.0)`; use this repository’s release tag to identify the integration build.

### Credits

Based on [Archi Alpha 0.12.0-AP](https://github.com/garrettjoecox/2ship2harkinian/releases/tag/0.12.0-AP) and [Mouse Camera Controls #922](https://github.com/2ship2harkinian/2ship2harkinian/pull/922). Thanks to garrettjoecox, lightmanLP, and the 2Ship2Harkinian community. This repository provides the integration patch and build automation. The package includes upstream license notices.

---

## Español

**[Descargar para Windows x64 (.zip)](https://github.com/StanleyCM/2Ship-Anchor-Mouse/releases/download/v0.1.0-alpha/2Ship-Anchor-Mouse-Win64.zip)** · [Verificación SHA-256](https://github.com/StanleyCM/2Ship-Anchor-Mouse/releases/download/v0.1.0-alpha/SHA256SUMS.txt) · [Notas de la versión](https://github.com/StanleyCM/2Ship-Anchor-Mouse/releases/tag/v0.1.0-alpha)

Esta compilación de la comunidad combina los controles de cámara con mouse y el multijugador de Anchor en [2Ship2Harkinian](https://github.com/2ship2harkinian/2ship2harkinian), el port de Majora’s Mask para PC. **No incluye la ROM del juego.** Usa tu propia copia compatible. Si tienes dudas, usa el [verificador de compatibilidad del proyecto original](https://2ship.equipment/).

### Instalación rápida

1. Descarga el ZIP y `SHA256SUMS.txt`. Antes de extraerlo, ejecuta el comando de abajo en PowerShell desde la carpeta de descargas y compara el resultado con el archivo de verificación.
2. Extrae el ZIP en una carpeta nueva. Coloca allí tu ROM compatible, ejecuta `2ship.exe` y sigue la indicación del primer inicio para generar los datos del juego.
3. Pulsa **Esc** y aplica **Settings → Presets → PC Experience**. Comprueba **Mouse Enabled** en **Settings → Controls** y **Free Look** en **Enhancements → Camera**.
4. Cierra el menú y pulsa **F2** para capturar o liberar el mouse.

```powershell
Get-FileHash .\2Ship-Anchor-Mouse-Win64.zip -Algorithm SHA256
```

| Controles predeterminados | Acción |
| --- | --- |
| **WASD** | Mover a Link |
| **X / C** | A / B |
| **Espacio** | Start |
| **Esc / F2** | Abrir ajustes / capturar o liberar el mouse |

Para reasignar botones, abre **Settings → Controls → Popout Bindings Window**.

### Jugar con otra persona mediante Anchor

1. En la pantalla de selección de partida de ambas PC, abre **Network → Anchor**.
2. Usa el mismo **servidor**, **Room ID** y **Team ID** en ambas copias, y activa Anchor.
3. Entra en la misma zona para comprobar que pueden verse. Si el mouse no mueve la cámara, verifica las dos opciones del paso de instalación y pulsa **F2** con el menú cerrado.

### Qué se probó

| Función | Alcance de las pruebas de la alfa |
| --- | --- |
| **Multijugador con Anchor** | Dos instancias entraron en la misma sala y los jugadores pudieron verse en South Clock Town. |
| **Cámara con mouse y Anchor** | Se comprobó la cámara libre, el apuntado con arco, la sensibilidad y la captura con **F2** mientras Anchor estaba conectado. |
| **Archipelago** | Se comprobó que abre el menú de configuración. Las notas no documentan una partida completa de Archipelago. |

Si pruebas Anchor y Archipelago juntos, desactiva la sincronización de objetos de Anchor. Si encuentras un problema, [abre un issue](https://github.com/StanleyCM/2Ship-Anchor-Mouse/issues) e incluye la etiqueta de la versión, tu versión de Windows y los pasos para reproducirlo.

### Compilar desde el código fuente

Necesitas Windows 10/11 x64, Git, Python 3, CMake 3.26 o posterior y Visual Studio 2022 con **Desarrollo para el escritorio con C++** (MSVC v143 y Windows SDK). Desde la raíz del repositorio ejecuta:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\Compilar-2Ship.ps1
```

El script descarga el commit base fijado, aplica el parche de integración e inicializa los submódulos. Compila el ejecutable Release x64 y `2ship.o2r` con red y Archipelago habilitados. El ZIP y su suma de verificación se guardan en `package` y también se publican como artefactos de GitHub Actions. El juego puede mostrar `Archi Alpha (0.11.0)`; para identificar esta compilación, usa la etiqueta de la release de este repositorio.

### Créditos

Basado en [Archi Alpha 0.12.0-AP](https://github.com/garrettjoecox/2ship2harkinian/releases/tag/0.12.0-AP) y [Mouse Camera Controls #922](https://github.com/2ship2harkinian/2ship2harkinian/pull/922). Gracias a garrettjoecox, lightmanLP y la comunidad de 2Ship2Harkinian. Este repositorio aporta el parche de integración y la automatización de compilación. El paquete incluye los avisos de licencia de los proyectos originales.
