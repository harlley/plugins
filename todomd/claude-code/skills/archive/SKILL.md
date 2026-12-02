---
name: archive
description: Archive a finished list of this project's todo.md backlog. Use when the user asks to archive, file away, or put away a list.
---

1. Find the list the user named in the backlog and read its ID from the `### ` heading's trailing comment. If no list matches, or more than one does, ask which one.
2. If the list still has tasks that are not marked `[x]`, tell the user how many and archive only after they confirm.
3. Call the todomd `archive_list` tool with `project_dir` set to the absolute path of the project this chat works in and `list_id` set to that ID.
4. Report the archived list's name and task count. Show any error as is. Never move or delete a list by editing the backlog yourself.
