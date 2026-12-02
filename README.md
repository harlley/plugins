# Harlley Oliveira's plugins

Plugins for Claude Code and the ChatGPT desktop app, built by [Harlley Oliveira](https://harlley.dev). This repository is the marketplace both apps install from: it holds the packaged plugins for each app, not their source code.

## Plugins

| Plugin | Version | What it does |
| --- | --- | --- |
| [duet-sql](https://harlley.dev/duet-sql) | 0.3.0 | Run read-only SQL on PostgreSQL and SQLite while a live panel shows every query, the database that answered and the full result. |
| [fluencylog](https://fluencylog.com) | 0.5.2 | English fluency coaching while you work: on request, it corrects the English you write in the chat, logs your mistakes and vocabulary on your Mac, and reviews your progress. |
| [inboxia](https://harlley.dev/inboxia) | 0.1.0 | Your Gmail inbox, one week at a time, worked through inboxia's own UI while you watch. |
| [todo.md](https://harlley.dev/todomd) | 1.0.0-rc.3 | Open this project's TODO.md board beside the chat and work on its tasks in isolated Git worktrees. |

## Installing in Claude Code

Add the marketplace once, then install a plugin by name:

```sh
claude plugin marketplace add harlley/plugins
claude plugin install duet-sql@harlley
claude plugin install fluencylog@harlley
claude plugin install inboxia@harlley
claude plugin install todomd@harlley
```

Start a new session, or run `/reload-plugins` in an open one.

## Installing in the ChatGPT desktop app

Codex runs the ChatGPT desktop app's plugins and ships with the app. Add the marketplace once with Codex, then install a plugin by name:

```sh
codex plugin marketplace add harlley/plugins
codex plugin add duet-sql@harlley
codex plugin add fluencylog@harlley
codex plugin add inboxia@harlley
codex plugin add todomd@harlley
```

Restart the app to load the plugin.

## Installing in OpenCode

Copy the plugin's skill folder into OpenCode's skills folder:

```sh
git clone --depth 1 https://github.com/harlley/plugins.git
cp -R plugins/inboxia/opencode/skills/inboxia ~/.config/opencode/skills/
```

## Updating

In Claude Code, run `claude plugin marketplace update harlley`, then `/reload-plugins` in a session.

In the ChatGPT desktop app, run `codex plugin marketplace upgrade harlley`, then restart the app.

## License

Each plugin's license is the LICENSE file in its folder.
