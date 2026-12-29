# Run Brewser on Windows

You need Windows 11 on an ordinary x64 PC, and
[Docker Desktop](https://docs.docker.com/desktop/setup/install/windows-install/).

## Set up Docker (once)

1. Docker Desktop needs WSL, Microsoft's Linux layer. If you don't have it, right-click PowerShell, choose
   **Run as administrator**, run `wsl --install`, and restart the PC. This also installs Ubuntu.
2. Install Docker Desktop and start it. It opens on a sign-in screen. You don't need an account, so choose **Skip**.
3. Wait until it says it is running.

## Install Brewser

1. Open PowerShell from the Start menu, the normal way this time.
2. Paste this and press Enter. Nothing moves on the screen while it downloads, so keep this window open until it prints your
   owner key.

   ```powershell
   irm https://github.com/mohammadchehab/brewser-releases/releases/latest/download/install.ps1 | iex
   ```

3. Save the owner key it prints. It is shown once.
4. Add `http://127.0.0.1:8080/mcp` to your agent. In Claude Code:
   `claude mcp add --transport http brewser http://127.0.0.1:8080/mcp`
5. Open `http://127.0.0.1:8080/take-over` in Chrome or Edge to watch, or to take over. Firefox can't show the video here.

Run the same command again to upgrade. Your sign-ins and settings are kept.

## If you work in Ubuntu on Windows

In Docker Desktop, open **Settings**, **Resources**, **WSL integration**, and turn on your Ubuntu. Then open Ubuntu and
run the same command as on Linux:

```bash
curl -fsSL https://github.com/mohammadchehab/brewser-releases/releases/latest/download/install.sh | sh
```

Pick one of the two ways and stay with it. They keep their data in different places, so switching starts you afresh.

## If something goes wrong

- **"Docker is installed but not running":** start Docker Desktop, wait for it, and run the command again.
- **"Docker is set to Windows containers":** right-click the Docker icon near the clock and choose
  **Switch to Linux containers**.
- **A port is already in use:** pick another one, then run the install command again in the same window:
  `$env:BREWSER_PORT = '8090'`. The addresses above then use 8090.
- **The take-over page opens but the picture stays blank:** move the video ports the same way:
  `$env:BREWSER_UDP_PORTS = '41100-41109'`.
- **"The video connection failed (network or TURN)":** press **Connect** again. It can happen when the computer's clock
  jumps.

Brewser runs only while your PC is on and Docker Desktop is running. For work that should continue when your computer is
off, run it on a small server.

## Remove it

```powershell
docker rm -f brewser
docker volume rm brewser              # deletes your sign-ins and settings
Remove-Item -Recurse $HOME\.brewser
```
