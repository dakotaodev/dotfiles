"""Validate only in disposable HOME/XDG directories; no real-home apply."""

import argparse
import json
import os
from pathlib import Path
import re
import shutil
import subprocess
import tempfile
import tomllib


ROOT = Path(__file__).resolve().parents[1]
TARGETS = {
    ".zshrc",
    ".config/nvim/init.lua",
    ".config/nvim/lazy-lock.json",
    ".config/opencode/opencode.jsonc",
    ".config/starship.toml",
    ".config/cmux/cmux.json",
    "Library/Application Support/com.mitchellh.ghostty/config.ghostty",
}


def run(args, env, cwd, timeout=60):
    return subprocess.run(
        args, env=env, cwd=cwd, check=True, text=True,
        stdout=subprocess.PIPE, stderr=subprocess.STDOUT, timeout=timeout,
    ).stdout


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--plugins", action="store_true")
    args = parser.parse_args()
    tool_path = os.pathsep.join(("/opt/homebrew/bin", "/usr/local/bin", os.defpath))
    tools = {
        name: shutil.which(name, path=tool_path)
        for name in ("chezmoi", "nvim", "zsh", "git")
    }
    for name, path in tools.items():
        if not path:
            raise RuntimeError(f"Required tool missing: {name}")

    with tempfile.TemporaryDirectory(prefix="dotfiles-check-") as temp:
        base = Path(temp)
        home = base / "home"
        home.mkdir()
        env = {
            "HOME": str(home),
            "PATH": tool_path,
            "TERM": "xterm-256color",
            "LANG": "en_US.UTF-8",
            "TMPDIR": str(base),
            "XDG_CONFIG_HOME": str(home / ".config"),
            "XDG_DATA_HOME": str(base / "data"),
            "XDG_STATE_HOME": str(base / "state"),
            "XDG_CACHE_HOME": str(base / "cache"),
            "GIT_CONFIG_NOSYSTEM": "1",
            "GIT_CONFIG_GLOBAL": os.devnull,
            "GIT_TERMINAL_PROMPT": "0",
        }
        config = base / "chezmoi.toml"
        config.write_text("")
        chezmoi = [
            tools["chezmoi"], "--source", str(ROOT), "--destination", str(home),
            "--config", str(config), "--cache", str(base / "chezmoi-cache"),
            "--persistent-state", str(base / "chezmoi-state.boltdb"),
        ]
        run(chezmoi + ["apply"], env, base)
        expected = TARGETS.copy()
        if os.uname().sysname != "Darwin":
            expected -= {
                ".config/cmux/cmux.json",
                "Library/Application Support/com.mitchellh.ghostty/config.ghostty",
            }
        actual = {str(p.relative_to(home)) for p in home.rglob("*") if p.is_file()}
        assert actual == expected, (actual - expected, expected - actual)
        run(chezmoi + ["verify"], env, base)
        assert run(chezmoi + ["diff"], env, base) == ""
        assert not (home / ".zshrc.local").exists()
        local_shell = home / ".zshrc.local"
        local_shell.write_text("# Unmanaged machine-local test fixture\n")
        run(chezmoi + ["apply"], env, base)
        assert local_shell.read_text() == "# Unmanaged machine-local test fixture\n"
        run(chezmoi + ["verify"], env, base)
        assert run(chezmoi + ["diff"], env, base) == ""
        run([tools["zsh"], "-n", str(home / ".zshrc")], env, base)
        tomllib.loads((home / ".config/starship.toml").read_text())
        if ".config/cmux/cmux.json" in expected:
            json.loads((home / ".config/cmux/cmux.json").read_text())
        opencode = (home / ".config/opencode/opencode.jsonc").read_text()
        opencode = re.sub(r"^\s*//.*$", "", opencode, flags=re.MULTILINE)
        provider = json.loads(opencode)["provider"]
        assert provider == {"openai": {"options": {"apiKey": "{env:OPENAI_API_KEY}"}}}
        lock = json.loads((home / ".config/nvim/lazy-lock.json").read_text())
        assert len(lock) == 18
        assert all(re.fullmatch(r"[0-9a-f]{40}", p["commit"]) for p in lock.values())
        for target in expected:
            text = (home / target).read_text()
            assert not re.search(r"/(?:Users|home)/[^/\s]+", text), target
            assert not re.search(
                r"(?:gh[pousr]_[A-Za-z0-9]{20,}|sk-[A-Za-z0-9]{20,}"
                r"|-----BEGIN .*PRIVATE KEY-----)", text
            ), target
        init = home / ".config/nvim/init.lua"
        lua_check = "assert(loadfile(" + json.dumps(str(init)) + "))"
        output = run([tools["nvim"], "--headless", "-u", "NONE", "-i", "NONE",
                      "-c", "lua " + lua_check, "-c", "qa"], env, base)
        assert not re.search(r"Error (?:detected|executing|in )", output), output
        print("PASS: exact targets, isolated apply/verify/diff, syntax, portable paths")
        if args.plugins:
            output = run(
                [tools["nvim"], "--headless", "-i", "NONE",
                 "+Lazy! restore", "+qa"], env, base, timeout=600,
            )
            # Startup errors can otherwise exit Neovim with status zero.
            assert not re.search(r"Error (?:detected|executing|in )|Failed to run", output), output
            plugin_dir = Path(env["XDG_DATA_HOME"]) / "nvim/lazy"
            assert (plugin_dir / "bufferline.nvim").is_dir(), (
                output, sorted(str(p.relative_to(base)) for p in base.rglob("lazy.nvim"))
            )
            for name, entry in lock.items():
                commit = run(
                    [tools["git"], "-C", str(plugin_dir / name), "rev-parse", "HEAD"],
                    env, base,
                ).strip()
                assert commit == entry["commit"], (name, commit, entry["commit"])
            assert json.loads((home / ".config/nvim/lazy-lock.json").read_text()) == lock
            smoke = ROOT / "tests/smoke.lua"
            output = run(
                [tools["nvim"], "--headless", "-i", "NONE",
                 "-c", "luafile " + str(smoke)], env, base, timeout=120,
            )
            assert not re.search(r"Error (?:detected|executing|in )|Failed to run", output), output
            assert "PASS: Neovim startup" in output, output
            print("PASS: fresh restore, all 18 plugin commits, Neovim startup and mappings")


if __name__ == "__main__":
    try:
        main()
    except subprocess.CalledProcessError as exc:
        print(exc.stdout)
        raise
