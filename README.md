# My Dotfiles

Personal dotfiles for macOS, managed with [chezmoi](https://www.chezmoi.io/).

## Design

These dotfiles assume that most commands are run by an AI agent (Claude Code), and only some by hand.

- **One shell: zsh.** Agents write bash/zsh syntax, so there is no separate interactive shell.
- **`.zshenv`** holds environment variables and `PATH` only. Every zsh reads it, including the non-interactive shells agents use.
- **`.zshrc`** has a short common part, then `[[ -n $CLAUDECODE ]] && return`. Everything below that line (vi mode, fzf, starship, aliases, autosuggestions) is for humans only.
- **No alias shadows a standard command** (`cat`, `ls`, `rm`, `diff`, ...). Agents and pasted commands get the behavior they expect.
- **Claude Code guard:** a `PreToolUse` hook (`~/.claude/hooks/guard-rm.sh`) asks for confirmation before any recursive `rm`.

## What is managed

| Path | Purpose |
| --- | --- |
| `.zshenv`, `.zprofile`, `.zshrc` | Shell |
| `.config/starship.toml` | Prompt (human shells only) |
| `.config/nvim/` | Neovim (lazy.nvim, plugins pinned in `lazy-lock.json`) |
| `.gitconfig`, `.config/git/ignore` | Git (`git lg` log format) |
| `.config/mise/config.toml` | Runtimes (rust, terraform) |
| `.claude/` | Claude Code agents, commands, hooks, status line |
| `Library/Application Support/com.mitchellh.ghostty/config` | Ghostty |
| `Brewfile` | Homebrew packages |

`~/.claude/settings.json` is not managed: it holds machine-specific settings.

## Setup on a new machine

```sh
# 1. Homebrew
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

# 2. chezmoi and the dotfiles
brew install chezmoi
chezmoi init --apply https://github.com/suzushin54/dotfiles.git

# 3. Packages
brew bundle install --file=~/Brewfile

# 4. Login shell (macOS default is already zsh)
chsh -s /bin/zsh
```

Then add the `PreToolUse` hook to `~/.claude/settings.json`:

```json
"hooks": {
  "PreToolUse": [
    { "matcher": "Bash",
      "hooks": [{ "type": "command", "command": "bash ~/.claude/hooks/guard-rm.sh", "timeout": 5 }] }
  ]
}
```

## Day-to-day

```sh
chezmoi edit ~/.zshrc        # edit the source
chezmoi apply ~/.zshrc       # apply one file
chezmoi status               # check for drift before a full `chezmoi apply`
chezmoi cd                   # commit and push from the source directory
```
