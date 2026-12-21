#!/usr/bin/env python3
from __future__ import annotations

import json
import os
import pathlib
import re
import shutil
import subprocess
import sys
import tempfile

ROOT = pathlib.Path(__file__).resolve().parents[1]


def run(args: list[str], *, input_text: str | None = None, env: dict[str, str] | None = None) -> None:
    print("+", " ".join(args))
    command_env = os.environ.copy()
    command_env["NVIM_LOG_FILE"] = os.devnull
    if env:
        command_env.update(env)
    subprocess.run(args, input=input_text, text=True, check=True, cwd=ROOT, env=command_env)


required = [
    "Brewfile",
    "dot_zprofile",
    "dot_zshrc",
    "dot_config/cmux/cmux.json.tmpl",
    "dot_config/cmux/CHEATSHEET.md",
    "dot_config/ghostty/config",
    "dot_config/nvim/init.lua",
    "dot_config/nvim/lazy-lock.json",
    "dot_local/bin/executable_cmux-nvim",
]
for relative in required:
    if not (ROOT / relative).is_file():
        raise SystemExit(f"missing required file: {relative}")

text_extensions = {"", ".json", ".jsonc", ".lua", ".md", ".py", ".sh", ".tmpl", ".toml", ".zsh"}
secret_patterns = [
    re.compile(r"-----BEGIN (?:RSA |EC |OPENSSH )?PRIVATE KEY-----"),
    re.compile(r"gh[pousr]_[A-Za-z0-9_]{20,}"),
    re.compile(r"sk-[A-Za-z0-9]{20,}"),
]
for path in ROOT.rglob("*"):
    if not path.is_file() or ".git" in path.parts or path.suffix not in text_extensions:
        continue
    content = path.read_text(errors="ignore")
    if ("/" + "Users/") in content:
        raise SystemExit(f"hard-coded macOS home path in {path.relative_to(ROOT)}")
    for pattern in secret_patterns:
        if pattern.search(content):
            raise SystemExit(f"possible secret in {path.relative_to(ROOT)}")

run(["zsh", "-n", str(ROOT / "dot_zprofile")])
run(["zsh", "-n", str(ROOT / "dot_zshrc")])
run(["zsh", "-n", str(ROOT / "dot_local/bin/executable_cmux-nvim")])
run(["zsh", "-n", str(ROOT / "bootstrap.sh")])

for lua in sorted((ROOT / "dot_config/nvim").rglob("*.lua")):
    run(["nvim", "--clean", "--headless", "+lua assert(loadfile(" + repr(str(lua)) + "))", "+qa"])

template = (ROOT / "dot_config/cmux/cmux.json.tmpl").read_text()
if shutil.which("chezmoi"):
    rendered = subprocess.run(
        ["chezmoi", "execute-template"], input=template, text=True,
        check=True, capture_output=True, cwd=ROOT
    ).stdout
else:
    rendered = template.replace("{{ .chezmoi.homeDir }}", os.environ["HOME"])
json.loads(rendered)
json.loads((ROOT / "dot_config/nvim/lazy-lock.json").read_text())

with tempfile.TemporaryDirectory() as temporary:
    temp = pathlib.Path(temporary)
    cmux_dir = temp / ".config/cmux"
    cmux_dir.mkdir(parents=True)
    (cmux_dir / "cmux.json").write_text(rendered)
    if shutil.which("cmux"):
        isolated_env = os.environ.copy()
        isolated_env["HOME"] = temporary
        run(["cmux", "config", "doctor", "--scope", "global"], env=isolated_env)

ghostty = shutil.which("ghostty")
if ghostty:
    run([ghostty, "+validate-config", f"--config-file={ROOT / 'dot_config/ghostty/config'}"])

print("All dotfile validation checks passed.")
