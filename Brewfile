# Brewfile — `brew bundle install --file=~/Brewfile` で復元する
# 2026-12 棚卸し: 実際に使っているものだけを残した

tap "anomalyco/tap"
tap "anthropics/tap"
tap "sqldef/sqldef"

# --- shell / terminal ---
brew "starship"
brew "zsh-autosuggestions"
brew "zsh-syntax-highlighting"
brew "fish"                      # zsh への移行が落ち着いたら削除する
brew "fzf"
brew "fd"
brew "ripgrep"
brew "eza"
brew "bat"
brew "tree"
brew "jq"
brew "jump"
brew "direnv"

# --- dotfiles / git ---
brew "chezmoi"
brew "gh"
brew "ghq"
brew "lazygit"

# --- editor ---
brew "neovim"
brew "leaf-markdown-viewer"

# --- languages / runtimes ---
brew "mise"                      # rust / terraform は ~/.config/mise/config.toml
brew "go"
brew "node"
brew "pnpm", link: false
brew "pyenv"
brew "uv"
brew "cocoapods"                 # ruby はこの依存として入る

# --- dev tools ---
brew "grpcurl"
brew "mkcert"
brew "mysql-client"
brew "sqldef/sqldef/mysqldef", trusted: true
brew "poppler"

# --- AI agents ---
brew "codex"
brew "herdr"
brew "anomalyco/tap/opencode", trusted: true
cask "anthropics/tap/ant", trusted: true

# --- apps ---
cask "alt-tab"
cask "blackhole-2ch"
cask "flashspace"
cask "font-hack-nerd-font"
cask "keycastr"
cask "monitorcontrol"
cask "mysql-shell"
cask "wezterm"                   # 普段は Ghostty（Ghostty 本体は brew 管理外）
