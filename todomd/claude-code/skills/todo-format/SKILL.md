---
name: todo-format
description: Edit this project's TODO.md in the format the todo.md board reads. Use before adding, editing, tagging, prioritizing, or moving tasks and lists.
---

The task file is `TODO.local.md` when it exists, otherwise `TODO.md`, at the root of the project's main checkout. Edit it directly. Keep everything you do not change exactly as it was, including frontmatter, `#` and `##` sections, paragraphs, and other tasks.

## Lists

Each `###` heading starts a list. There are no sub-lists: every `###` is a peer.

```markdown
### Release <!-- id:7f3a21 instructions:Context for every task in this list. -->
```

`instructions:` is optional and runs to the end of the comment, so keep `id:` before it.

## Tasks

A task is one line under a list, with an optional description below it:

```markdown
- [ ] !! Fix the login redirect <!-- id:b81c04 tags:auth,bug -->
  > The description is the prompt an agent reads for this task.
  > More `>` lines continue it.
```

- Status: `[ ]` todo, `[~]` doing, `[?]` ready for review, `[x]` done.
- Priority goes right before the title: `!` low, `!!` medium, `!!!` high. No marker counts as low.
- Metadata lives in one trailing `<!-- ... -->` comment, with fields separated by spaces:
  - `id:` is a stable ID of letters, digits, `_`, or `-`. Give new tasks 6 random lowercase hex characters, such as `id:4e9d1a`. Never change an existing ID, and keep IDs unique in the file.
  - `tags:` is a comma-separated list without spaces, such as `tags:auth,bug`. The key is always `tags`, plural, even for a single tag. Tag names use letters, digits, `_`, `.`, or `-`.
- The description is the `>` blockquote indented two spaces under the task.

## Edits

- To tag a task, extend its existing `tags:` field, or add `tags:<name>` after the ID inside the same comment. Never add a second comment.
- To move a task, move its line together with its description.
- Mark a task `[x]` only when its work is done and integrated.
- Do not delete a finished list to archive it. Archive it with the todomd `archive_list` tool, which moves it to `TODO.archived.md` like the board's archive action.
