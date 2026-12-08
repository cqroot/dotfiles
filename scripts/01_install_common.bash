#!/usr/bin/env bash

if [ ! -f /etc/arch-release ]; then
    echo "This script is only for Arch Linux. Exiting."
    exit 0
fi

if ! grep -q 'archlinuxcn' /etc/pacman.conf; then
    echo '
[archlinuxcn]
Server = https://mirrors.ustc.edu.cn/archlinuxcn/$arch' | sudo tee -a /etc/pacman.conf
    sudo pacman -Syy --noconfirm
    sudo pacman -S --noconfirm --needed archlinuxcn-keyring
fi

sudo pacman -Syyu --noconfirm &&
    sudo pacman -Sy --noconfirm --needed \
        base-devel \
        bat \
        brave-bin \
        chezmoi \
        clash-verge-rev \
        firefox \
        fish \
        flameshot \
        flatpak \
        fzf \
        ghostty \
        git \
        git-delta \
        go \
        golangci-lint \
        go-tools \
        lazygit \
        less \
        mpv \
        neovim \
        npm \
        nfs-utils \
        noto-fonts-cjk \
        obsidian \
        opencode \
        papirus-icon-theme \
        paru \
        python-pip \
        ripgrep \
        sqlite3 \
        starship \
        thunderbird \
        yazi \
        zellij \
        zoxide

paru -S --noconfirm visual-studio-code-bin

sudo flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo
sudo flatpak remote-modify flathub --url=https://mirrors.ustc.edu.cn/flathub
# sudo flatpak remote-modify flathub --url=https://mirrors.sjtug.sjtu.edu.cn/flathub
#
# sudo flatpak install -y flathub com.google.Chrome
sudo flatpak install -y flathub com.tencent.WeChat
sudo flatpak install -y flathub com.visualstudio.code
sudo flatpak install -y flathub org.b3log.siyuan
