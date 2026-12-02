---
name: clean
description: Remove the worktree of a todo.md task that is done and integrated. Use when the user asks to clean up a finished task's worktree or branch.
---

1. Call the todomd `clean_task` tool with `project_dir` set to the absolute path of the project this chat works in and `task_id` set to the task the user named. The task must be marked `[x]`.
2. The tool removes the worktree and branch only after Git proves the work was integrated, and keeps the task row. If it cannot prove that, it keeps the worktree and returns an error.
3. Show any error as is. Never remove the worktree or branch by hand.
