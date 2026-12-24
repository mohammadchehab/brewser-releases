<!-- Edit README.tmpl, not README.md, then run ./render-readme.sh. The version is in VERSION. -->
<p align="center">
  <img src="assets/mark.svg" width="72" alt="Brewser">
</p>

<h1 align="center">Brewser</h1>

<p align="center">
  <b>Your agent drives your browser. You stay in control.</b><br>
  Claude, Codex, or any agent that connects MCP servers drives it for you, signed in as you.
</p>

<p align="center">
  <a href="https://dogfood.95-216-0-105.sslip.io/">Website</a> ·
  <a href="https://github.com/mohammadchehab/brewser-releases/releases/latest">Latest release</a> ·
  <a href="#agent-skills">Agent skills</a>
</p>

---

## Get Brewser

| | Status |
|---|---|
| **Linux x64 tarball** | ✅ Available now, [v0.1.1](https://github.com/mohammadchehab/brewser-releases/releases/tag/v0.1.1) |
| **Self-host with Docker** | 🔜 Next release |
| **Mac app** (Homebrew and download) | 🔜 Next release |

### Linux tarball

```bash
curl -fsSLO https://github.com/mohammadchehab/brewser-releases/releases/download/v0.1.1/brewser-0.1.1-linux-x64.tar.gz
curl -fsSLO https://github.com/mohammadchehab/brewser-releases/releases/download/v0.1.1/SHA256SUMS
sha256sum -c --ignore-missing SHA256SUMS
tar -xzf brewser-0.1.1-linux-x64.tar.gz
```

### Mac app (next release)

From the next release, the signed Mac app installs with Homebrew:

```bash
brew tap mohammadchehab/brewser https://github.com/mohammadchehab/brewser-releases && brew install --cask brewser
```

### Self-host with Docker (next release)

From the next release, one line runs Brewser on your own Linux x64 machine with Docker. It is published
with that release.

---

## Agent skills

The Brewser skill teaches your agent how to drive Brewser. It is in
[skills/brewser](https://github.com/mohammadchehab/brewser-releases/tree/main/skills/brewser). To add it to your agent:

```bash
npx skills add mohammadchehab/brewser-releases
```

---

## Releases

Every release is published on the [Releases page](https://github.com/mohammadchehab/brewser-releases/releases), with `SHA256SUMS` so you can check every file.

<sub>© 2026 Brewser. This repository holds releases only, no source code.</sub>
