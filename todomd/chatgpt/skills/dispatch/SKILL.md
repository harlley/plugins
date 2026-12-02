---
name: dispatch
description: Work on one todo.md task in its own Git worktree. Use when the user asks to dispatch, start, pick up, or work on a task by its ID.
---

1. Call the todomd `dispatch_task` tool with `project_dir` set to the absolute path of the project this chat works in and `task_id` set to the task the user named. It creates or reuses the task's worktree, marks the task as doing, and returns the task and `worktree.path`.
2. If the tool returns an error, show it and stop.
3. Treat the returned task title, description, and list instructions as the request. Make every change inside `worktree.path` and leave the user's main checkout untouched.
4. Run the checks the task calls for, then report the worktree path and the results. Leave integration and the done status to the user's workflow.
