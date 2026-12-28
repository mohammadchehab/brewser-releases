# Run Brewser on Windows, in Ubuntu

You need Windows 10 or 11 on an ordinary x64 PC (not ARM). 16 GB of memory is a good size.

## Set up Docker (once)

1. Right-click PowerShell, choose **Run as administrator**, run `wsl --install`, and restart the PC. This installs WSL,
   Microsoft's Linux layer, with Ubuntu. If you have WSL but not Ubuntu, run `wsl --install -d Ubuntu`.
2. Open Ubuntu from the Start menu and choose a user name and password.
3. Install [Docker Desktop](https://docs.docker.com/desktop/setup/install/windows-install/) and start it. It opens on a
   sign-in screen. You don't need an account, so choose **Skip**.
4. In Docker Desktop, open **Settings**, **Resources**, **WSL integration**, turn on Ubuntu, and apply.

## Install Brewser

1. In Ubuntu, paste this and press Enter. Nothing moves on the screen while it downloads, so keep this window open until it
   prints your owner key.

   ```bash
   curl -fsSL https://github.com/mohammadchehab/brewser-releases/releases/latest/download/install.sh | sh
   ```

2. Save the owner key it prints. It is shown once.
3. Add `http://127.0.0.1:8080/mcp` to your agent. In Claude Code:
   `claude mcp add --transport http brewser http://127.0.0.1:8080/mcp`
4. In your Windows browser, open `http://127.0.0.1:8080/take-over` to watch, or to take over.

Run the same command again to upgrade. Your sign-ins and settings are kept in `~/.brewser` in Ubuntu.

## If something goes wrong

- **Docker is not found, or can't be reached:** check that Docker Desktop is running and that Ubuntu is turned on under
  **WSL integration**.
- **Docker says a port is not available, or the picture stays blank:** Windows sometimes keeps the video ports for
  itself. This moves them and prints a new owner key:

  ```bash
  rm -f ~/.brewser/owner-key.sha256
  curl -fsSL https://github.com/mohammadchehab/brewser-releases/releases/latest/download/install.sh | BREWSER_UDP_PORTS=40100-40109 sh
  ```

- **"The video connection failed (network or TURN)":** press **Connect** again. It can happen when the computer's clock
  jumps.

Brewser runs only while your PC is on and Docker Desktop is running. For work that should continue when your computer is
off, run it on a small server.

## Remove it

```bash
docker rm -f brewser
rm -rf ~/.brewser      # deletes your sign-ins and settings
```
