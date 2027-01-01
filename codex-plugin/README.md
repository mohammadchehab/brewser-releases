# Use Brewser with Codex

Say you ask Codex to find your last three invoices, and the site wants you to sign in first. With this plugin Codex works in your own Brewser, a browser you run yourself, and it's free. You open the page there, you sign in, you hand it back and Codex can carry on. The same when a site asks for a code or a payment, that part is yours. And you can watch the whole time.

## Before you start

You need a Brewser that's already running, on your computer or on your server. You don't have one yet? Install it first: https://brewser.ai/install

It prints an owner key when you install it. Save it, because you only see it once and you need it here.

## Set it up

1. Install the plugin:

   ```bash
   codex plugin marketplace add mohammadchehab/brewser-releases
   codex plugin add brewser@brewser
   ```

2. Is your Brewser on another computer or a server? Then add your own address. It has to start with https:// and end in /mcp. If Brewser is on the same computer, skip this step.

   ```bash
   codex mcp add brewser --url https://your-address/mcp
   ```

   This opens the sign-in by itself, so you can skip the command in step 3.

3. Sign in:

   ```bash
   codex mcp login brewser
   ```

   A page from your own Brewser opens, you enter the owner key there and click Allow. Then it asks for a name for your agent. Keep the one that's there, or type one if the box is empty, and click Allow again. If it says "Another agent already uses this name", type a different one and click Allow.

4. Start a new chat in Codex and ask for something on a website, for example "Use Brewser to open my phone company's site, find my last three invoices and tell me the total." If Codex says it can't find Brewser, quit the app, open it again and start a new chat.

## When you sign in to a site

Press reload in Brewser before you type a password, and finish signing in before you hand back, because the agent can see what's still on the page.

## What it connects to

Only your own Brewser: the one on your computer, or the address you added. The plugin doesn't run a program on your computer. Your Brewser opens the websites your agent goes to for you, and the pages your agent reads go to the company behind the model you use.

## Take it off

```bash
codex mcp logout brewser
codex plugin remove brewser@brewser
```

If you ran `codex mcp add`, also run `codex mcp remove brewser`.

## Privacy and help

Privacy: https://brewser.ai/privacy

Something not working? Write to contact@brewser.ai
