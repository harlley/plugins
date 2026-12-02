---
name: board
description: Open this project's todo.md board beside the chat. Use when the user asks to open, show, or see the board, the task board, or the backlog.
---

1. Call the todomd `start_board` tool with `project_dir` set to the absolute path of the project this chat works in.
2. Open the returned `url` in your in-app browser panel beside the chat right away. Do not only print the URL, and never render the board inside the chat.
3. If the tool returns an error, show it and stop.
