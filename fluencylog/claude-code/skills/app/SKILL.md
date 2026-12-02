---
name: app
description: Install, update or open the fluencylog macOS app that the fluencylog plugin carries. Use when the user runs this skill, or asks in any language to open, install, start or update the fluencylog app (for example "open fluencylog" or "abra o fluencylog"). Requires the fluencylog MCP server (open_app tool).
---

# Opening the fluencylog app

The plugin carries the fluencylog macOS app: a menu-bar app whose Alt+Space shortcut checks, improves or translates the text selected in any app.

Call `open_app`, with no arguments. It installs the app into `~/Applications` the first time, replaces it when the plugin carries another version, and opens it. Tell the user in one line what it did, from the tool's result, in the language they used. When it fails, tell them in one line why.

Opening the app does not start coaching mode.

If the `open_app` tool is not available, tell the user to install or re-enable the fluencylog plugin and restart the chat.
