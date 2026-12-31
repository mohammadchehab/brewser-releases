<!-- Edit README.tmpl, not README.md, then run ./render-readme.sh. The version is in VERSION. -->
<p align="center">
  <img src="assets/mark.svg" width="72" alt="Brewser">
</p>

<h1 align="center">Brewser</h1>

<p align="center">
  <b>Brewser is an AI agent browser that runs on your own server.</b><br>
  You use Claude, Codex, Hermes or another agent as you do now, and when it has to do something on a website, it can do it in Brewser.<br>
  And if the site wants a password or a code? It can stop and give you a link, you do that part, and it can carry on.<br>
  You don't pay anything if you host it yourself. Your sign-ins and your browsing history stay on your server, none of it is sent to us.
</p>

<p align="center">
  <a href="https://brewser.ai">Website</a> ·
  <a href="#run-it-yourself">Self-host</a> ·
  <a href="recipes">Recipes</a> ·
  <a href="https://brewser.dev">Developers</a> ·
  <a href="https://brewser.ai/compare">Compare</a> ·
  <a href="https://github.com/mohammadchehab/brewser-releases/issues/new/choose">Report a bug</a>
</p>

<p align="center">
  <img src="assets/first-issue.gif" width="560" alt="Brewser on github.com: the agent opens the VS Code repository, searches the issues for the label good first issue, and opens one of the 15 results.">
</p>

## Why I built it

I'd ask an agent to do something on a site and it would tell me yes. An hour later it would come back with "oh, well, we
couldn't, because of this and because of that."

It was using the browser on my own computer, the one I was working on. It was slow, it clashed with the tabs I was opening,
and it ate the memory. If I switched the computer off, the job was dead. Sometimes it started writing Playwright scripts
instead, and it felt like it was trying to hack the site. And when someone changes something on the site, you have to go
back and update the scripts.

So I built Brewser. The agent's browser runs on a server, so I can switch my laptop off and it keeps working. It clicks and
types on the page like I would. When it needs me it sends me a link, I tap on it, I do my bit, and it continues.

You can use it for anything you'd do in a browser: collecting data from sites, running your business or your social media
accounts, following stocks, applying for jobs.

## What it does

- It works with Claude, Codex, Hermes, or anything else that connects to an MCP server.
- It can scrape. Ask your agent for a table and it reads the pages for you, also on sites where you're signed in. For the same job every morning, a short
  [Python script](https://brewser.dev/scripts) and cron do it without an agent.
- You sign in to a site once in Brewser, and the agent uses that session until the site ends it.
- At a password, a code or a payment, the agent hands over to you. You do that step and hand back.
- Each task gets its own window, called a Space. v0.2.2 runs up to eight at once.

## Privacy

- Your browser profile, with your sign-ins and your history, stays in a folder on your own server. We can't see it, and we
  can't see which sites you visit.
- When a site asks for a password, you take over and type it into the browser yourself, and it isn't sent to us. Press
  reload in Brewser before you type a password, because something your agent did on the page earlier could still read what
  you type. Don't let Brewser save the password. After you hand back, the agent can see what's still on the page, so finish
  signing in first.
- The pages your agent reads go to the company behind that agent, such as Anthropic or OpenAI. Their terms say what they do
  with them.
- The live view doesn't use another company's server to connect.
- Brewser still contacts Google by itself, for example for a spelling dictionary the first time it starts.

## If you use Playwright MCP or Ego Lite

Playwright MCP is good for testing your own site at your desk. Ego Lite is a browser app for a Mac or a Windows PC. Brewser
is for when the browser should run on a Linux server, stay signed in, and call you when a site needs you. These pages say
where each one is better:

- [Playwright MCP alternatives, by job](https://brewser.ai/blog/playwright-mcp-alternatives)
- [Brewser vs Playwright MCP](https://brewser.ai/blog/brewser-vs-playwright)
- [Brewser vs Ego Lite](https://brewser.ai/blog/brewser-vs-ego-lite)
- [Ego Lite on Linux](https://brewser.ai/blog/ego-lite-linux)
- [Brewser vs Browse AI](https://brewser.ai/blog/brewser-vs-browse-ai)

## Licence

Brewser is free to self-host, for yourself or at work. You may not sell it or offer it to others as a hosted service.
The full terms are in [LICENSE.md](LICENSE.md).

## Run it yourself

You need Docker, and a computer or server with an x64 processor (not ARM). The container may use up to 6 GB of memory and
2 CPU cores.

On Linux, paste this in a terminal:

```bash
curl -fsSL https://github.com/mohammadchehab/brewser-releases/releases/latest/download/install.sh | sh
```

On Windows 11, start Docker Desktop and paste this in PowerShell:

```powershell
irm https://github.com/mohammadchehab/brewser-releases/releases/latest/download/install.ps1 | iex
```

If you don't have Docker Desktop yet, follow [Run Brewser on Windows](guides/windows.md). If you already run Brewser in
Ubuntu on Windows, keep using the Linux command there, because the PowerShell one starts empty.

On a Mac, put it on a Linux server and open it in Chrome or Edge. The [hosting guide](https://brewser.dev/host) shows how.

1. Save the owner key it prints. You only see it once.
2. Add `http://127.0.0.1:8080/mcp` to your agent. In Claude Code:
   `claude mcp add --transport http brewser http://127.0.0.1:8080/mcp`
3. Open `http://127.0.0.1:8080/take-over` to watch the agent or take over from it. On Windows, use Chrome or Edge, because
   Firefox can't show the video there.
   In 0.2.2, if a menu is still open in Brewser, a take-over link can't open its Space. That can be the three-dots
   menu, a right-click menu, the site information or the tab search. The page then says "The Space that needs you did
   not open." Press Connect, close the menu, and open the link again.

If it works for you, please star this repository so other people can find it. Our hosted version isn't open yet. You can
[ask us to tell you when it opens](https://brewser.ai/request-access). Asking is free, with no card
and no commitment. The first 10 people to sign up get their first month of Personal free when it opens, then it's $12 a
month.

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
browser's sandbox. Normal Docker on Ubuntu is fine.

### From your phone, or from Claude on the web

After the install above, Brewser only listens on the machine it runs on. To open it on your phone, follow
[Use Brewser from your phone](guides/phone.md). It goes over Tailscale, so nothing is opened to the internet.

Claude on the web can't reach that private address. For that you need a server with a public IP and
[your own domain](guides/phone.md#use-your-own-domain-instead).

## Teach your agent to use it

This adds the Brewser skill, which tells your agent how to open a window, work on a page and hand over to you:

```bash
npx skills add mohammadchehab/brewser-releases
```

Then try one of the [recipes](recipes). They are tasks you paste into your agent.

## What to know before you install

- Some sites block automated browsers, or browsers on data-center addresses. Brewser doesn't get around that.
- Since v0.2.1, the "Continue with Google" pop-up opens and your agent can follow it. We haven't tested a finished sign-in
  yet, so use an email and password where you can.
- A new install only shows the video on the machine it runs on. To open it from your phone or another computer, follow
  [Use Brewser from your phone](guides/phone.md). If you use your own domain, UDP ports 50100 to 50109 must also be open in
  the server's firewall. Do step 2 of that guide again after every upgrade with the installer.
- Sites that need WebGL, such as some 3D and design tools, are off by default. To turn it on, set `BREWSER_WEBGL=1` when you
  install, and again each time you upgrade. It gives web pages more ways to attack the browser, so do it only if you
  trust the sites you open.
- Eight agents can be connected at once, and each open Space uses one of those connections. When they're all in use, the
  next agent is told so. Close a Space you don't need, then try again.
- Brewser doesn't warn you about dangerous sites, such as fake login pages.
- A page can try to trick an agent with hidden instructions. Sign in only to the accounts the task needs, and watch
  tasks that matter.
- This is early software. The current release is v0.2.2. To get a notification when there is a new one, press **Watch**, then **Custom**, then
  **Releases**.

## Help make it better

You can [report a bug](https://github.com/mohammadchehab/brewser-releases/issues/new/choose), share a recipe, or write a
setup guide for your server. [CONTRIBUTING.md](CONTRIBUTING.md) explains how.

## Roadmap

These are the days we plan for, and they can move.

| Version | Planned for | What you get |
|---|---|---|
| 0.2.1 | Released on 29 December 2026 | Install it on Windows 11 with Docker Desktop and one line in PowerShell. You don't need Ubuntu any more |
| 0.2.2 | Released on 30 December 2026 | See the site's mobile version when you take over from your phone, and give each profile its own proxy. Your passwords are better protected from your agent |
| 0.2.3 | 4 January 2027 | See which Space is waiting for you, and your agent can answer a page that asks "Are you sure?". The Mac version was planned for this one too, but it's delayed, and there's no new date yet |
| 0.2.4 | 7 January 2027 | Bring your logins, bookmarks and history from Chrome, on Windows and Linux |
| 0.2.5 | 10 January 2027 | Have more than 8 agents at once |
| 0.2.6 | 13 January 2027 | Restart Brewser and your agent keeps its Space |
| 0.2.7 | 16 January 2027 | Take-over on the phone gets better, and Stop works when a pop-up is open |

There's a bit more about each one on [brewser.ai/roadmap](https://brewser.ai/roadmap).

## Releases

Every release is on the [Releases page](https://github.com/mohammadchehab/brewser-releases/releases), with
`SHA256SUMS` so you can check each file.

<details>
<summary>Download only the browser, v0.2.2 for Linux x64</summary>

```bash
curl -fsSLO https://github.com/mohammadchehab/brewser-releases/releases/download/v0.2.2/brewser-0.2.2-linux-x64.tar.xz
curl -fsSLO https://github.com/mohammadchehab/brewser-releases/releases/download/v0.2.2/SHA256SUMS
sha256sum -c --ignore-missing SHA256SUMS
tar -xJf brewser-0.2.2-linux-x64.tar.xz
```

</details>

<sub>© 2026 Brewser.</sub>
