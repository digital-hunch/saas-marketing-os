---
paths:
  - "**/*.md"
---

# The dollar sign in Markdown

There are no formulas in these repositories, but Markdown renderers read text between two dollar signs as a formula: prices turn into italics with the spaces stripped. Escaping with a backslash doesn't help: the built-in Markdown editor in VS Code, where the team opens `.md` files, shows a blank in its place.

- In `.md` outside code, don't put a dollar sign before a number. Write currency as a code: `USD 15K`, `USD 5–10K`, `USD 8,000/mo`. In a table with prices, move the currency into the column header ("Price, USD") and keep plain numbers in the cells.
- Pounds and euros (£, €) don't break formulas; leave them as they are.
- Inside inline code and code blocks, leave the dollar sign alone: there it's a shell variable.
- Safety net: switch off formula rendering in the VS Code preview (the setting `markdown.math.enabled: false` in the workspace's `.vscode/settings.json`; the file is not part of the template, create your own). Export to Drive doesn't render formulas either (`publish-to-drive`, flag `-f markdown-tex_math_dollars`).
