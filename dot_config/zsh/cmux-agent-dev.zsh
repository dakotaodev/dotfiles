# cmux helpers. This file is sourced from ~/.zshrc by install.sh.

# Open the current directory (or a supplied project) as a cmux workspace.
cproj() {
  cmux "${1:-$PWD}"
}

# A compact status view that is useful when several agents are running.
cagents() {
  cmux top --all --processes --sort cpu
}

# Return to the next agent that needs attention.
cnext() {
  cmux jump-to-unread
}

# Open the current repository's diff in cmux without stealing focus.
cdiff() {
  cmux diff --source branch --cwd "${1:-$PWD}" --no-focus
}

# Open the cross-tool shortcut reference in a cmux Markdown pane.
ccheat() {
  cmux markdown open "$HOME/.config/cmux/CHEATSHEET.md"
}

# Short, explicit Neovim launcher for the current project.
v() {
  nvim "${@:-.}"
}

