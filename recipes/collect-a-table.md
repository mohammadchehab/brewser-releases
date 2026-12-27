# Collect a table from a site

**What you get:** a CSV with the columns you choose, one row for each item on the site.

**Sign in first:** nothing for a public site. For a site with a login, sign in to it in Brewser before you start.

**Paste this into your agent:**

```text
Use Brewser to open <address of the list>.
Collect the <number> newest items. Open each one.
Make a CSV with <column 1>, <column 2>, <column 3> and a link.
Read one page a second at most.
Check that no item is in there twice, and tell me if any are missing.
```

**Every morning:** use a script and cron instead of an agent. [This one](https://brewser.ai/blog/scrape-website-behind-login-ai-agent#daily) saves
a list to a CSV and reports only the new rows, and [this one](https://brewser.dev/recipes/watch-page) shows what changed on a page.

**Where it stops for you:** a sign-in, a code or a bot check. Some sites block automated browsers, and Brewser doesn't get around that.

**Tested with:** Claude, on cpsc.gov/Recalls, 50 rows, 27 December 2026, with a newer build than 0.2.0. The agent opened the list and read the recall pages with a small function. Not tested on 0.2.0.
