# Web

Use the browser tool this environment has: a browser MCP (Playwright, Chrome, Firefox devtools), a built-in preview, or the `agent-browser` CLI. Prefer reading the page structure (accessibility snapshot) to find elements, and screenshots to judge how it looks.

With `agent-browser`:

```bash
agent-browser open <url>
agent-browser snapshot                 # accessibility tree with @refs
agent-browser click "@12"              # or a CSS selector
agent-browser fill "input[name=email]" "user@example.com"
agent-browser type "<selector>" "text" # real keystrokes, fires JS handlers
agent-browser wait "<selector>"
agent-browser screenshot <dir>/qa-1-login.png
agent-browser eval "location.href"
```

- **Login:** find where test credentials live in `.ai/project.md`. Never print or commit them.
- **Dynamic pages:** wait for the element you expect before asserting.
- **Errors:** read the console and failed network requests after each flow; an error there is a finding even when the screen looks fine.
- **Evidence:** save screenshots outside the repo with descriptive names, and attach them to the report or PR.
