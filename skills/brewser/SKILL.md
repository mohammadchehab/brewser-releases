---
name: brewser
description: Drive the person's Brewser browser through its MCP server. Open a Space, work on sites they are signed in to, and hand sign-ins, 2FA, CAPTCHAs and payments to them. Load it when a task needs a real, signed-in browser that the person can watch.
---

# Brewser

Brewser is a browser your agent drives while the person watches. Each task runs in its own **Space** (a browser
window) with the person's sign-ins. A bar shows who is in control, with **Take over** and **Stop**, and only the
person can press them.

## Connect

The person adds Brewser's MCP server as a connector (Streamable HTTP) in Claude, Hermes, Pi,
OpenCode, Cursor, Gemini CLI or any MCP client:

```
http://127.0.0.1:8080/mcp          self-hosted, on the same machine
https://<their Brewser address>/mcp    anywhere else
```

Signing in has two steps in the browser: the person enters their **owner key** (the access token they got when
their instance was set up), then names the agent and allows it to drive Brewser.

## When to use

- The task needs a site the person is signed in to (mail, a shop, a dashboard), or a page that needs a real browser.
- The person wants to watch the agent work, or to take over at any point.

## Steps

1. **Pick a profile (optional).** `profile_list` lists the profiles (id, name, and which one is current). Each
   has its own sign-ins, such as personal or work.
2. **Open a Space.** `space_create` with `task` (what you are doing, at most 120 characters; the person sees it as
   the Space's name and in the bar) and, optionally, `profile` (an id from `profile_list`; omit it for the profile
   the person is looking at). It returns a `space_id`. There is one Space per sign-in at a time. Self-hosted
   v0.2.2 takes eight agent connections at once and each open Space uses one; when they are all in use, the answer
   says so and names the Spaces you hold. A hosted plan has its own cap. Either way, release a Space of yours that you no longer
   need, or ask the person to.
3. **Show it in the chat.** Call `view_open` with the `space_id` right after `space_create`, on every task, before
   any `page_` tool. It refreshes by itself, so once per Space is enough. It is view only.
4. **Work on the page.** Every `page_`, `run_` and `space_release` call names the `space_id`. `space_list` lists
   the Spaces you hold.
   - `page_navigate`: load an http(s) URL. Answers the committed URL and title.
   - `page_wait`: wait for exactly one thing: `ms`, a `ref` (with `state`), `text`, `url`, `title`, or `until`
     `load` or `idle` (default timeout 30 s).
   - `page_snapshot`: the visible elements, each with a `ref`. `scope`: `viewport` (default), `full_page`, or
     `subtree` with `root`.
   - `page_click`: click by `ref`, or at a point in CSS pixels of the viewport; `count` 2 is a double click.
   - `page_fill`: replace the text in up to 50 fields in one call (`fields`: each a `ref` and its `text`).
   - `page_type`: insert text into the focused element (at most 4 KiB). `page_press`: press one key.
   - `page_scroll`: a wheel event of `dx`/`dy` at a point.
   - `page_read`: the accessibility tree (`kind` `ax`, the default) or `html`.
   - `page_screenshot`: the viewport, or a clip of it, as a PNG. Use this for an image you need to look at.
   - `page_evaluate`: run one JavaScript function in the page (default deadline 10 s, at most 60 s).
   - `page_fetch`: fetch a URL from inside the page, with its cookies and origin (text up to 512 KiB).
   - `page_upload`: attach files to a file input, or to the control that opens its chooser, by `ref`. Each file is
     base64 with a name, or a `file_id` from `upload_link`; at most 20 MB in all.
   - `upload_link`: a one-time URL to PUT one file of up to 20 MB (`curl -T file URL`), for 15 minutes and this
     Space only. It is a secret: do not show it to anyone.
5. **Tell the person what you are doing.** `run_task` sets the task line in the bar (at most 120 characters).
   `run_action` labels the next action on the cursor pill (at most 80 characters).
6. **Finish.** `space_release` with the `space_id` and `outcome` `done` or `error` (with a message of at most 200
   characters). The browser closes the Space.

## Hand back to the person

Call `run_hand_off` when the page needs the person: a sign-in, a password, 2FA, a CAPTCHA, a payment, or a choice
only they can make. Not for cookie banners: decline the optional cookies and go on.

- `message`: what they should do, at most 200 characters.
- Tell them in the chat what to do, with the take-over link the call answers with. They take over from their Mac or
  their phone and type straight into the browser, so never ask them for a password in the chat.
- In 0.2.1 the link can open a different Space. Tell them the task's name, and to click the number at the top right and
  pick the one that says **Running** with that name.
- In 0.2.2, if a menu is still open in Brewser, a take-over link can't open its Space. That can be the three-dots
  menu, a right-click menu, the site information or the tab search. The page then says "The Space that needs you did
  not open." Press Connect, close the menu, and open the link again.
- Before you hand over a page for a password, open it again with `page_navigate` if you can, and don't run anything on it
  after that.
- Wait for their reply. Do not poll: calls answer `paused` until they press **Hand back** in the bar. Then carry on
  from where you stopped.

The person can also press **Take over** or **Stop** at any time. Only they can.
