# Gloomy Rise — Server Pack (v1.4.4)

Official server pack for **Gloomy Rise** (Minecraft **1.16.5**, Forge **36.2.34**).

🔗 **CurseForge Page:** [Gloomy Rise](https://github.com/BMProjects-Development/Gloomy-Rise)

---

## Requirements
* **64-bit Java 8** (required for Minecraft 1.16.5 / Forge 36.2.34; newer Java versions may fail to launch).
* At least **4–8 GB RAM** recommended for the server (defaults to `minRam: 4G`, `maxRam: 8G`).

---

## Quick Start

### Windows
1. Extract the archive into a separate empty folder (ideally without non-ASCII characters in the path and outside OneDrive).
2. Run **`startserver.bat`**.
3. The script checks Java, downloads `serverstarter-2.4.1.jar`, installs Forge `1.16.5-36.2.34` with its libraries, and starts the server.
4. Accept the EULA (`eula=true` in `eula.txt`) on first run if prompted.

### Linux
1. Extract the archive into a separate folder.
2. Make the script executable and run it:
   ```bash
   chmod +x startserver.sh
   ./startserver.sh