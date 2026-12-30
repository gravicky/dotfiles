#!/usr/bin/env bash
# Rebuild this laptop's setup on a fresh Fedora (KDE) install. Safe to re-run.
set -euo pipefail
cd "$(dirname "$0")"

echo "==> Packages"
sudo dnf install -y @sway-desktop-environment stow git zsh fzf eza bat ripgrep ncdu neovim zoxide \
  zsh-autosuggestions zsh-syntax-highlighting jetbrains-mono-fonts grim slurp jq libnotify wl-clipboard \
  gcc make unzip fd-find nodejs golang luarocks lua-devel glances
# Package names that vary between Fedora releases: install what exists, skip the rest
for p in cliphist fontawesome-fonts-all gitleaks util-linux-user; do
  sudo dnf install -y "$p" || echo "   (skipped $p)"
done

echo "==> COPR: keyd, WezTerm"
sudo dnf copr enable -y alternateved/keyd
sudo dnf copr enable -y wezfurlong/wezterm-nightly
sudo dnf install -y keyd wezterm

echo "==> Flatpak: Obsidian"
flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo
flatpak install -y flathub md.obsidian.Obsidian

echo "==> Starship + fzf-tab"
command -v starship >/dev/null || curl -sS https://starship.rs/install.sh | sh -s -- -y
mkdir -p ~/.config
starship preset nerd-font-symbols -o ~/.config/starship.toml
[[ -d ~/.zsh/fzf-tab ]] || git clone https://github.com/Aloxaf/fzf-tab ~/.zsh/fzf-tab

echo "==> Dark mode"
gsettings set org.gnome.desktop.interface color-scheme 'prefer-dark'
gsettings set org.gnome.desktop.interface gtk-theme 'Breeze-Dark'

echo "==> Link dotfiles"
stow --no-folding sway waybar rofi zsh wezterm nvim

echo "==> System files (keyd, battery limit)"
./install-system.sh

echo "==> Default shell"
[[ "$SHELL" == */zsh ]] || chsh -s "$(command -v zsh)"

echo "==> Rust"
if [[ ! -x ~/.cargo/bin/rustup ]]; then
  curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y
fi
mkdir -p ~/.zfunc
~/.cargo/bin/rustup completions zsh > ~/.zfunc/_rustup
~/.cargo/bin/rustup completions zsh cargo > ~/.zfunc/_cargo

echo "Done. Reboot, then log into the Sway session."
