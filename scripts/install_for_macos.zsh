#!/usr/bin/env zsh

if [[ "$(uname -s)" != "Darwin" ]]; then
    echo "This script is only for macOS. Exiting."
    exit 0
fi

# Skip Homebrew's confirmation prompts.
export HOMEBREW_NO_ASK=1

if ! command -v brew >/dev/null 2>&1; then
    echo "Homebrew is not installed. Please install it from https://brew.sh and try again."
    exit 1
fi

readonly FORMULAS=(
    # Common CLI tools
    bat
    fzf
    git
    git-delta
    go
    goimports
    golangci-lint
    lazygit
    mpv
    neovim
    node
    python
    ripgrep
    sqlite
    starship
    yazi
    zellij
    zoxide

    # Neovim language servers and formatters
    bash-language-server
    black
    gofumpt
    gopls
    lua-language-server
    prettier
    pyright
    shellcheck
    shfmt
    stylua
    tombi
)

readonly CASKS=(
    # Applications
    clash-verge-rev
    ghostty
    localsend
    siyuan
    visual-studio-code
    betterdisplay
    mos
    deepseek-harness

    # Fonts
    font-caskaydia-cove-nerd-font
    font-fira-code-nerd-font
)

brew update
brew upgrade

brew install "${FORMULAS[@]}"
brew install --cask "${CASKS[@]}"

# Packages distributed through third-party taps or npm
brew install anomalyco/tap/opencode-v2
brew install hougesen/tap/kdlfmt

