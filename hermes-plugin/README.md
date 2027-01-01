# Use Brewser with Hermes Agent

Say you ask Hermes to find your last three invoices, and the site wants you to sign in first. With this plugin Hermes works in your own Brewser, a browser you run yourself, and it's free. You open the page there, you sign in, you hand it back and Hermes can carry on. The same when a site asks for a code or a payment, that part is yours. And you can watch the whole time.

## Before you start

You need a Brewser that's already running, on your computer or on your server. You don't have one yet? Install it first: https://brewser.ai/install

It prints an owner key when you install it. Save it, because you only see it once and you need it here.

## Set it up

1. Install the plugin and turn it on:

   ```bash
   hermes plugins install brewser
   hermes plugins enable brewser
   ```

2. Sign in. If Brewser is on the same computer:

   ```bash
   hermes mcp login brewser
   ```

   If it's on another computer or a server, add your own address instead. It has to start with https:// and end in /mcp.

   ```bash
   hermes mcp add brewser --url https://your-address/mcp --auth oauth
   ```

   A page from your own Brewser opens, or Hermes prints the link to it. You enter the owner key there and click Allow. Then it asks for a name for your agent. Keep the one that's there, or type one if the box is empty, and click Allow again. If you added your own address, Hermes then asks which tools to turn on. Press Enter for all of them.

3. Start a new chat in Hermes and ask for something on a website, for example "Use Brewser to open my phone company's site, find my last three invoices and tell me the total."

## When you sign in to a site

Press reload in Brewser before you type a password, and finish signing in before you hand back, because the agent can see what's still on the page. Then press Hand back and write to Hermes that you're done.

## What your agent can do with it

It can open websites in your Brewser, click, type, upload files and run scripts on a page. It can also use the sites you're signed in to there. Hermes doesn't ask you before each of these steps.

If you want it to ask, add Brewser with its address and turn asking on. You need the address for this even if Brewser is on the same computer, and then it's `http://127.0.0.1:8080/mcp`.

```bash
hermes mcp add brewser --url http://127.0.0.1:8080/mcp --auth oauth
hermes config set mcp_servers.brewser.trust untrusted
```

Start a new chat, and Hermes asks before each step. You can allow it once, for that chat or always. If nobody is there to answer, the step doesn't run. In `/yolo` mode, or if you've turned approvals off, it won't ask.

## What it connects to

Only your own Brewser: the one on your computer, or the address you added. The plugin doesn't run a program on your computer. Your Brewser opens the websites your agent goes to for you, and the pages your agent reads go to the model you use. If that model is a company's, like Anthropic's or OpenAI's, they go to that company.

Hermes doesn't store your owner key. It stores the sign-in you get with it, in its `mcp-tokens` folder on the computer where Hermes runs. To delete that sign-in, run `hermes mcp logout brewser`.

## Take it off

```bash
hermes plugins disable brewser
hermes plugins remove brewser
```

If you ran `hermes mcp add`, also run `hermes mcp remove brewser`.

## Privacy and help

Privacy: https://brewser.ai/privacy

Something not working? Write to contact@brewser.ai
