<!-- Edit README.tmpl, not README.md, then run ./render-readme.sh. The version is in VERSION. -->
<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/mohammadchehab/brewser-releases/main/assets/mark-dark.svg">
    <img src="assets/mark.svg" width="72" alt="Brewser">
  </picture>
</p>

<h1 align="center">Brewser</h1>

<p align="center">
  <b>Brewser is an AI agent browser that runs on your own server.</b><br>
  You use Claude, Codex, Hermes or another agent as you do now, and when it has to do something on a website, it can do it in Brewser.<br>
  And if the site wants a password or a code? It can stop and give you a link, you do that part, and it can carry on.<br>
  It's free, you host it yourself, and your logins stay on your own server.
</p>

<p align="center">
  <a href="#run-it-yourself">Install</a> ·
  <a href="#give-it-a-job">Recipes</a> ·
  <a href="https://brewser.dev">Guides</a> ·
  <a href="https://brewser.ai/compare">Compare</a> ·
  <a href="https://brewser.ai">Website</a> ·
  <a href="https://github.com/mohammadchehab/brewser-releases/issues/new/choose">Report a bug</a>
</p>

<p align="center">
  <img src="assets/groceries.gif" width="640" alt="An agent fills an online grocery cart from a list of ten items, and the person checks it on their phone.">
</p>

## Run it yourself

### What you need

- **Docker**, or Docker Desktop on Windows 11
- **Processor:** x64, so Intel or AMD, not ARM
- **CPU:** 2 cores. The installer doesn't let Brewser use more
- **Memory:** 4 GB or more on a server. On a Windows PC, 16 GB is a good size. The installer lets Brewser use up to
  6 GB, and less on a smaller server
- **Disk:** 10 GB free. Brewser itself takes about 2.5 GB, and an upgrade needs room for the old and the new one

### Install it

**1. Run the installer.** On Linux, paste this in a terminal:

```bash
curl -fsSL https://github.com/mohammadchehab/brewser-releases/releases/latest/download/install.sh | sh
```

On Windows 11, start Docker Desktop and paste this in PowerShell. The [Windows guide](guides/windows.md) helps if you don't have
Docker Desktop yet, or if you already run Brewser in Ubuntu on Windows.

```powershell
irm https://github.com/mohammadchehab/brewser-releases/releases/latest/download/install.ps1 | iex
```

On a Mac, put it on a Linux server and open it in Chrome or Edge. The [hosting guide](https://brewser.dev/host) shows how.

Save the owner key it prints, because you only see it once.

**2. Connect your agent.** The address is `http://127.0.0.1:8080/mcp`. If you use Claude Code, paste these two:

```bash
claude mcp add --transport http brewser http://127.0.0.1:8080/mcp
npx skills add mohammadchehab/brewser-releases
```

The second one is a skill. Your agent reads in there how to open a window in Brewser, how to work on a page and how to give it to
you when it needs you.

If you use Codex, paste these three instead. The last one opens a page from your own Brewser, you enter the owner key there and
click Allow:

```bash
codex plugin marketplace add mohammadchehab/brewser-releases
codex plugin add brewser@brewser
codex mcp login brewser
```

The skill is already in the plugin. Is your Brewser on a server? Then you need your own address, and the
[plugin's page](codex-plugin/README.md) has the command for that.

**3. Watch it.** Open `http://127.0.0.1:8080/take-over` and you see what your agent is doing, and you can take over there too. On
Windows, use Chrome or Edge, because Firefox can't show the video there.

So now give it a job, there are five below. And if it did the job for you, please star this repository so other people can find it.

<details>
<summary>Start the same container by hand, without piping a script to sh</summary>

```bash
curl -fsSLO https://github.com/mohammadchehab/brewser-releases/releases/latest/download/seccomp-userns.json
key=$(head -c 32 /dev/urandom | base64 | tr -d '\n=' | tr '+/' '-_'); echo "owner key: $key"
docker run -d --name brewser --restart unless-stopped --shm-size 1g \
  --security-opt seccomp=seccomp-userns.json \
  -p 127.0.0.1:8080:8080 -p 127.0.0.1:50100-50109:50100-50109/udp \
  -v brewser:/data -e BREWSER_OWNER_KEY_SHA256="$(printf %s "$key" | sha256sum | cut -d' ' -f1)" \
  ghcr.io/mohammadchehab/brewser-releases:0.2.2
```

</details>

If the container keeps restarting, check whether Docker itself is running inside a container, because that can block the
browser's sandbox.

### From your phone, or from Claude on the web

After the install, Brewser only listens on the machine it runs on. To open it on your phone or another computer, follow
[Use Brewser from your phone](guides/phone.md). It goes over Tailscale, so nothing is opened to the internet. Do step 2 of that
guide again after every upgrade.

Claude on the web can't reach that private address. For that you need a server with a public IP and
[your own domain](guides/phone.md#use-your-own-domain-instead).

### If you'd rather not host it

[Request access](https://brewser.ai/request-access) to a hosted version. First 10 sign-ups get a free month.

## Give it a job

Open one, copy the task and paste it into your agent. The last one is a Python script you run yourself. We ran all of them, and
you can see on the page what came out.

- [Find a job you can still apply for](https://brewser.dev/recipes/find-a-job)
- [Find out when a price drops](https://brewser.dev/recipes/price-drop)
- [Get the news in one short list](https://brewser.dev/recipes/news-list)
- [Find out what's leaving Netflix](https://brewser.dev/recipes/leaving-netflix)
- [Check your website for broken pages](https://brewser.dev/recipes/check-pages)

There are more in [recipes](recipes).

## What you get

- **You sign in once.** You do it in Brewser, and your agent can use that until the site signs you out. If you go
  from Claude to Codex later, you're still signed in.
- **It works without an MCP.** What if a site doesn't have one, or it broke this morning? Your agent can open the website and do
  it there.
- **It can scrape.** Ask for a table and your agent can read the pages, also where you're signed in. If you want the same table
  every morning, you can do that without an agent, with a short [Python script](https://brewser.dev/scripts) and cron.
- **It does more than one job.** Each one gets its own window, called a Space, so one agent can look for a flight while another
  one fills in a form. You can connect up to eight agents at once.

## Why I built it

I'd ask an agent to do something on a site and it would tell me yes. An hour later it would come back with "oh, well, we
couldn't, because of this and because of that."

It was using the browser on my own computer, the one I was working on. It was slow, it clashed with the tabs I was opening,
and it ate the memory. If I switched the computer off, the job was dead. Sometimes it started writing Playwright scripts
instead, and it felt like it was trying to hack the site. And when someone changes something on the site, you have to go
back and update the scripts.

So I built Brewser. The agent's browser runs on a server, so I can switch my laptop off and it keeps working. It clicks and
types on the page like I would. When it needs me it sends me a link, I tap on it, I do my bit, and it continues.

## Before you give it a password

- Press reload in Brewser before you type a password, because something your agent did on the page earlier could still read
  what you type. Don't let Brewser save the password. After you hand back, the agent can see what's still on the page, so finish
  signing in first.
- In 0.2.2, Caps Lock swaps capital and small letters on the take-over page. Don't use it there, use
  Shift instead.
- Your browser profile, with your sign-ins and your history, is kept in a folder on your own server, and none of it is sent to
  us. The company behind your agent, Anthropic for example, gets what the agent reads on the page. With a model you run yourself,
  that stays with you too.
- A page can have hidden instructions in it that try to trick your agent, and Brewser doesn't warn you about fake login pages. So
  sign in only to the accounts the task needs, and watch the tasks that matter.
- Brewser still contacts Google by itself, for example for a spelling dictionary the first time it starts.

## If something doesn't work

- Some sites block automated browsers, or browsers on data-center addresses. Brewser doesn't get around that.
- The "Continue with Google" pop-up opens and your agent can follow it. We haven't tested a finished sign-in yet, so use an email
  and password where you can.
- In 0.2.2, if a menu is still open in Brewser, a take-over link can't open its Space. That can be the three-dots menu, a
  right-click menu, the site information or the tab search. The page then says "The Space that needs you did not open." Press
  Connect, close the menu, and open the link again.
- If your agent says every connection is in use, close a Space you don't need and try again.
- Sites that need WebGL, such as some 3D and design tools, are off by default. To turn it on, set `BREWSER_WEBGL=1` when you
  install, and again each time you upgrade. It gives web pages more ways to attack the browser, so do it only if you trust the
  sites you open.

Something else? [Report a bug](https://github.com/mohammadchehab/brewser-releases/issues/new/choose).

## If you use Playwright MCP or Ego Lite

Playwright MCP is good for testing your own site at your desk. Ego Lite is a browser app for a Mac or a Windows PC. Brewser is for
when the browser should run on a server and stay signed in. These pages say where each one is better:

- [Playwright MCP alternatives, by job](https://brewser.ai/blog/playwright-mcp-alternatives)
- [Brewser vs Playwright MCP](https://brewser.ai/blog/brewser-vs-playwright)
- [Brewser vs Ego Lite](https://brewser.ai/blog/brewser-vs-ego-lite)
- [Ego Lite on Linux](https://brewser.ai/blog/ego-lite-linux)
- [Brewser vs Browse AI](https://brewser.ai/blog/brewser-vs-browse-ai)

## Roadmap

| Version | Planned for | What you get |
|---|---|---|
| 0.2.1 | Released on 29 December 2026 | Install it on Windows 11 with Docker Desktop and one line in PowerShell. You don't need Ubuntu any more |
| 0.2.2 | Released on 30 December 2026 | See the site's mobile version when you take over from your phone, and give each profile its own proxy. Your passwords are better protected from your agent |
| 0.2.3 | 4 January 2027 | See which Space is waiting for you, and your agent can answer a page that asks "Are you sure?". The Mac version was planned for this one too, but it's delayed. It ran on a Mac on 31 December, the last tests are still open, and there's no new date yet |
| 0.2.4 | 7 January 2027 | Bring your logins, bookmarks and history from Chrome, on Windows and Linux |
| 0.2.5 | 10 January 2027 | Have more than 8 agents at once |
| 0.2.6 | 13 January 2027 | Newer security fixes for the browser itself. Until you have it, keep your most important accounts out of Brewser |
| 0.2.7 | 13 January 2027, delayed to 16 January 2027 | Restart Brewser and your agent keeps its Space. The security fixes go first |
| 0.2.8 | 16 January 2027, delayed, no new date yet | Take-over on the phone gets better, and you can press Stop when a pop-up is open |

There's a bit more about each one on [brewser.ai/roadmap](https://brewser.ai/roadmap).

## Releases

The newest version is v0.2.2. You want to know when the next one is out? Press **Watch**, then
**Custom**, then **Releases**. All of them are on the [Releases page](https://github.com/mohammadchehab/brewser-releases/releases),
and there's a `SHA256SUMS` so you can check what you downloaded.

<details>
<summary>Download only the browser, v0.2.2 for Linux x64</summary>

```bash
curl -fsSLO https://github.com/mohammadchehab/brewser-releases/releases/download/v0.2.2/brewser-0.2.2-linux-x64.tar.xz
curl -fsSLO https://github.com/mohammadchehab/brewser-releases/releases/download/v0.2.2/SHA256SUMS
sha256sum -c --ignore-missing SHA256SUMS
tar -xJf brewser-0.2.2-linux-x64.tar.xz
```

</details>

## Help make it better

You can share a recipe, or write a setup guide for your server. [CONTRIBUTING.md](CONTRIBUTING.md) explains how.

## Licence

You can use Brewser for yourself or at work. You may not sell it or offer it to others as a hosted service. The full terms are in
[LICENSE.md](LICENSE.md).
