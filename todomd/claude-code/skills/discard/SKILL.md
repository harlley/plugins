---
name: discard
description: Abandon a todo.md task's worktree and reset the task to todo. Use when the user asks to discard, drop, or throw away the work on a task.
---

1. Call the todomd `discard_task` tool with `project_dir` set to the absolute path of the project this chat works in and `task_id` set to the task the user named.
2. Set `force` only when the user explicitly asks to discard uncommitted or unintegrated work. If the tool refuses because work would be lost, show the error and let the user decide. Never retry with `force` on your own.
3. Report success only when the tool returns a result. Show any error as is.
