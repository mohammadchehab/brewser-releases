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
  <a href="#connect-your-agent">Connect your agent</a>
</p>

<p align="center">
  <img src="assets/page.png" width="860" alt="Brewser: an agent summarising today's stories in its own Space, with Take over and Stop in the control bar">
</p>

---

## How it works

<table>
<tr>
<td width="50%"><img src="assets/signin.png" alt="Sign in once"></td>
<td width="50%"><img src="assets/agent.png" alt="Ask your agent"></td>
</tr>
<tr>
<td><b>1. Sign in to your sites once.</b><br>Your profile keeps those sessions and the agent works inside them. No new logins for every task.</td>
<td><b>2. Ask your AI agent.</b><br>It works in your browser, in its own Space, and you can watch it live.</td>
</tr>
<tr>
<td><img src="assets/handoff.png" alt="Hand-off"></td>
<td align="center"><img src="assets/takeover.png" height="300" alt="Take over from your phone"></td>
</tr>
<tr>
<td><b>3. When a site needs you, it hands off.</b><br>Sign-in, password, 2FA, CAPTCHA or payment: the agent stops and asks.</td>
<td><b>4. You take over, from your Mac or your phone.</b><br>You type on your own device, straight into the browser. Your passwords never go through your agent. Then Hand back, and it carries on.</td>
</tr>
</table>

---

## Connect your agent

Add this URL as an MCP server (connector) in Claude, Hermes, Pi, OpenCode, Cursor, Gemini CLI or any MCP client:

```
https://dogfood.95-216-0-105.sslip.io/mcp
```

It asks for your access token: the owner key you got when your instance was set up.

---

## Get Brewser

| | Status |
|---|---|
| **Linux x64 tarball** | ✅ Available now, [v0.1.1](https://github.com/mohammadchehab/brewser-releases/releases/tag/v0.1.1) |
| **Self-host with Docker** | 🔜 Next release |
| **Mac app** (Homebrew and download) | 🔜 Once the signed build ships |

### Linux tarball

```bash
curl -fsSLO https://github.com/mohammadchehab/brewser-releases/releases/download/v0.1.1/brewser-0.1.1-linux-x64.tar.gz
curl -fsSLO https://github.com/mohammadchehab/brewser-releases/releases/download/v0.1.1/SHA256SUMS
sha256sum -c --ignore-missing SHA256SUMS
tar -xzf brewser-0.1.1-linux-x64.tar.gz
```

---

## Pricing

| Personal | Pro | Enterprise |
|---|---|---|
| **$12 / month** | **$29 / month** | **Custom** |
| 1 Space running at a time | 3 Spaces running at a time | More Spaces for each person on your team |
| Take over from Mac or phone | Take over from Mac or phone | |
| 3-day trial, everything on | 3-day trial, everything on | |

Brewser is in request access. [Request access on the website](https://dogfood.95-216-0-105.sslip.io/).

---

## Releases

Every release is published on the [Releases page](https://github.com/mohammadchehab/brewser-releases/releases), with `SHA256SUMS` so you can check every file.

<sub>© 2026 Brewser. This repository holds releases only, no source code.</sub>
