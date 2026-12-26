<!-- Edit README.tmpl, not README.md, then run ./render-readme.sh. The version is in VERSION. -->
<p align="center">
  <img src="assets/mark.svg" width="72" alt="Brewser">
</p>

<h1 align="center">Brewser</h1>

<p align="center">
  <b>A browser for your AI agent, on your own server.</b><br>
  Your agent reaches a sign-in and stops. You finish it on your phone, and it carries on.<br>
  Free to self-host. Closed source.
</p>

<p align="center">
  <a href="https://brewser.ai">Website</a> ·
  <a href="#run-it-yourself">Self-host</a> ·
  <a href="recipes">Recipes</a> ·
  <a href="https://github.com/mohammadchehab/brewser-releases/issues/new/choose">Report a bug</a>
</p>

<p align="center">
  <img src="assets/agent.png" width="860" alt="An agent reading a news site in Brewser. The bar at the bottom names the task and has Take over and Stop buttons">
</p>

## Why I built it

I couldn't trust my agents with a browser. I'd ask for something and they'd say yes. An hour later they'd come back with
"we couldn't, because of this and that."

When the agent used the browser on my own computer, it was slow, it clashed with the tabs I was opening, and it ate my
memory. When I switched the computer off, the work died. Other times it started writing Playwright scripts, and it felt
like it was trying to hack the site instead of just using it. Then someone changes a button, and you're fixing scripts.

So I gave the agent a browser of its own, on a server. It clicks and types on the page, and it keeps going when my laptop
is off. When it needs me, it sends me a link. I tap it, do my bit, and it carries on.

Use it for whatever you do in a browser: running a business, social media accounts, following stocks, applying for jobs.

## What you get

- **Works with the agent you already use.** Claude, Codex, Hermes, or anything else that connects to an MCP server.
- **Stays signed in.** Sign in to a site once in Brewser, and your agent uses that session until the site ends it.
- **Stops for you.** At a password, a code or a payment, the agent hands over. You do that step and hand back.
- **Runs on your machine.** Your browser profile stays in a folder on your own server.
- **No task limit.** Each task gets its own window, called a Space. Run as many at once as your server can hold.

Brewser is free to self-host. It is **not open source**: this repository holds the releases, the agent skill, the
recipes and the bug tracker, and the browser's code is private. [LICENSE.md](LICENSE.md) says what you may do with it.

## Run it yourself

You need Linux on x64 (not ARM) and Docker. The container may use up to 6 GB of memory and 2 CPU cores.
A Mac app is in development.

```bash
curl -fsSL https://github.com/mohammadchehab/brewser-releases/releases/latest/download/install.sh | sh
```

1. Save the owner key it prints. It is shown once.
2. Add `http://127.0.0.1:8080/mcp` to your agent. In Claude Code:
   `claude mcp add --transport http brewser http://127.0.0.1:8080/mcp`
3. Open `http://127.0.0.1:8080/take-over` to watch, or to take over.

<details>
<summary>Prefer not to pipe a script to sh? The same container by hand</summary>

```bash
curl -fsSLO https://github.com/mohammadchehab/brewser-releases/releases/latest/download/seccomp-userns.json
key=$(head -c 32 /dev/urandom | base64 | tr -d '\n=' | tr '+/' '-_'); echo "owner key: $key"
docker run -d --name brewser --restart unless-stopped --shm-size 1g \
  --security-opt seccomp=seccomp-userns.json \
  -p 127.0.0.1:8080:8080 -p 127.0.0.1:50100-50109:50100-50109/udp \
  -v brewser:/data -e BREWSER_OWNER_KEY_SHA256="$(printf %s "$key" | sha256sum | cut -d' ' -f1)" \
  ghcr.io/mohammadchehab/brewser-releases:0.2.0
```

</details>

If the container keeps restarting, check whether Docker itself runs inside a container. That can block the browser's
sandbox. Normal Docker on Ubuntu is fine.

**To use it from your phone,** you need more than the install above. By default Brewser listens only on the machine it runs
on. [Use Brewser from your phone](guides/phone.md) connects the two over Tailscale, so nothing is opened to the internet.

**Claude on the web can't reach that private address.** For it, Brewser needs a server with a public IP and
[your own domain](guides/phone.md#use-your-own-domain-instead).

## Teach your agent to use it

The Brewser skill tells your agent how to open a window, work on a page and hand over to you:

```bash
npx skills add mohammadchehab/brewser-releases
```

Then try a [recipe](recipes): a ready-made task you paste into your agent.

## What to know before you install

- Some sites block automated browsers, or browsers on data-center addresses. Brewser does not get around that.
- "Continue with Google" and other sign-in popups do not work in v0.2.0. Sign in with an email and password where you can.
- v0.2.0 accepts five new agent connections in a row, then one more every six minutes. If a new agent can't connect, wait
  six minutes or run `docker restart brewser`. Agents that are already connected keep their connection.
- A page can try to trick an agent with hidden instructions. Sign in only to the accounts the task needs, and watch
  tasks that matter.
- It is early software. The current release is v0.2.0. To hear about new ones, press **Watch**, then **Custom**, then
  **Releases**.

## Help make it better

[Report a bug](https://github.com/mohammadchehab/brewser-releases/issues/new/choose), share a recipe, or write a setup
guide for your server. [CONTRIBUTING.md](CONTRIBUTING.md) says how. If Brewser is useful to you, a star helps other
people find it.

## Releases

Every release is on the [Releases page](https://github.com/mohammadchehab/brewser-releases/releases), with
`SHA256SUMS` so you can check each file.

<details>
<summary>Download only the browser, v0.2.0 for Linux x64</summary>

```bash
curl -fsSLO https://github.com/mohammadchehab/brewser-releases/releases/download/v0.2.0/brewser-0.2.0-linux-x64.tar.xz
curl -fsSLO https://github.com/mohammadchehab/brewser-releases/releases/download/v0.2.0/SHA256SUMS
sha256sum -c --ignore-missing SHA256SUMS
tar -xJf brewser-0.2.0-linux-x64.tar.xz
```

</details>

<sub>© 2026 Brewser. Built on Chromium.</sub>
