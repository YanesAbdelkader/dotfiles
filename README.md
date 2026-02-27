# Arch Sway Dotfiles

Personal dotfiles for a clean, opinionated Arch Sway setup.

you can get the distro from here : [Endeavour-OS](https://endeavouros.com/)

---

## Prerequisites

Update the system:

```bash
sudo pacman -Syu
```

Clone the repository:

```bash
git clone https://github.com/YanesAbdelkader/dotfiles.git ~/.dotfiles
```

```bash
cd ~/.dotfiles
```


---

## Packages

Core packages:

### 1- using pacman :
```bash
sudo pacman -S zsh fzf zoxide yazi alacritty fuzzel grim slurp dunst thunar fastfetch python-pywal sway swaylock waybar btop mpv
```
### 2- using yay :

you can install it from here => [YAY](https://github.com/Jguer/yay)

then : 

```bash
yay -S zen-browser-bin visual-studio-code-bin localsend-bin 
```

---

## Zsh

Set Zsh as default shell:

```bash
chsh -s "$(which zsh)"
```

---

## Installation

Create required directories:

```bash
mkdir -p ~/Pictures/Screenshots ~/Code
```

Move dotfiles into place (overwrites existing files):

```bash
mv -f ~/.dotfiles/.zshrc ~/.zshrc
```

```bash
mv -f ~/.dotfiles/alacritty ~/.config/
```

```bash
mv -f ~/.dotfiles/sway ~/.config/
```

```bash
mv -f ~/.dotfiles/waybar ~/.config/
```

```bash
mv -f ~/.dotfiles/fuzzel ~/.config/
```

```bash
mv -f ~/.dotfiles/swaylock ~/.config/
```

```bash
mv -f ~/.dotfiles/rename_files.sh ~/.local/bin/
```

---

## Post‑Installation

### Zsh Plugins

On first Zsh launch, `zinit` installs all defined plugins automatically.

### Wallpapers

You can get wallpapers from here:
https://github.com/YanesAbdelkader/wallpapers.git

---