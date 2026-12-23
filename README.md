# Brewser

**Your agent drives a real browser. You watch it, and you can take over at any moment.**

Brewser gives an AI agent its own Chromium: it reads pages, fills forms, clicks, and works
through the sites you're signed into. You see every step live, and you hold the keys.

**Site:** https://dogfood.95-216-0-105.sslip.io/

---

## Get Brewser

### Mac app
Apple silicon, macOS 14 or later.

- **Homebrew** (from 0.1.2):
  ```bash
  brew tap mohammadchehab/brewser https://github.com/mohammadchehab/brewser-releases
  brew install --cask brewser
  ```
- **Download** (from 0.1.2): the signed `Brewser-x.y.z-mac.zip` on the
  [latest release](https://github.com/mohammadchehab/brewser-releases/releases/latest).

### Self-host with Docker (from 0.1.2)
Linux x64 with Docker. One command installs the latest release and starts it:

```bash
curl -fsSL https://github.com/mohammadchehab/brewser-releases/releases/latest/download/install.sh | sh
```

It prints an owner key once. Only its SHA-256 is stored. It keeps everything in `~/.brewser`,
and running it again upgrades in place.

### Linux tarball
Works now, on the [v0.1.1 release](https://github.com/mohammadchehab/brewser-releases/releases/tag/v0.1.1):

```bash
curl -fsSLO https://github.com/mohammadchehab/brewser-releases/releases/download/v0.1.1/brewser-0.1.1-linux-x64.tar.gz
curl -fsSLO https://github.com/mohammadchehab/brewser-releases/releases/download/v0.1.1/SHA256SUMS
sha256sum -c --ignore-missing SHA256SUMS
tar -xzf brewser-0.1.1-linux-x64.tar.gz
```

---

## Connect your agent

Add Brewser as a connector (MCP) in Claude, Hermes or Pi:

```
https://dogfood.95-216-0-105.sslip.io/mcp
```

The endpoint asks for your access token: the owner key you were given when the instance was set up.

Then open the page the agent is using, watch it work, and take over whenever you want.

---

## Releases

Every release is published here: the Mac app, the Linux tarball, the seccomp profile for the
Docker container, the installer, and `SHA256SUMS` to check them all.

<sub>© Brewser. Releases only, no source code in this repository.</sub>
