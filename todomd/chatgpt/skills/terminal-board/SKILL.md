---
name: terminal-board
description: Open this project's todo.md terminal board in a pane beside the chat. Use when the user asks for the terminal board, the TUI, or the board in the terminal.
---

The terminal board is interactive, so never run it in your own shell tool.

1. Call the todomd `start_board` tool with `project_dir` set to the absolute path of the project this chat works in. Use the returned `terminal_board_command` below as COMMAND.
2. Open it in a pane beside the chat, choosing by environment:
   - If you have a terminal panel beside the chat, open a new terminal tab there and run COMMAND.
   - Otherwise, check your shell environment for the terminal that runs this chat and split it:
     - Rex, when `REX_SESSION` and `REX_BLOCK` are set: `rex split -s "$REX_SESSION" -b "$REX_BLOCK" --split=right --ratio 40 --focus=false -- sh -c "COMMAND"`. If `rex` is not on PATH, use `"$REX_BIN_DIR/rex"`.
     - tmux, when `TMUX` is set: `tmux split-window -h -d -l 40% -t "$TMUX_PANE" "COMMAND"`.
     - zellij, when `ZELLIJ` is set: `zellij run --direction right -- sh -c "COMMAND"`.
     - WezTerm, when `WEZTERM_PANE` is set: `wezterm cli split-pane --right --percent 40 -- sh -c "COMMAND"`.
     - kitty, when `KITTY_WINDOW_ID` is set: `kitty @ launch --location=vsplit sh -c "COMMAND"`. It needs remote control enabled in kitty.
   - If none applies, tell the user this terminal cannot be split for them and show COMMAND to run in a terminal beside the chat.
3. Tell the user where the terminal board opened.
