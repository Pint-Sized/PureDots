# ❄️ PureDots

*My NixOS and Hyprland dotfiles. Feel free to have a look around and take whatever you like!*

![Screenshot of my desktop](assets/screenshots/desktop.png)

## Info

- 🖥️ **OS:** NixOS 26.05, managed with flakes and Home Manager
- 🪟 **Window manager:** [Hyprland](https://hyprland.org), with Pyprland scratchpads
- 🎨 **Theme:** Gruvbox Material Dark Soft, applied everywhere by [Stylix](https://github.com/nix-community/stylix) (40+ other themes are one line away)
- 🐱 **Terminal:** Kitty
- 🐟 **Shell:** Fish
- 📝 **Editor:** Neovim, configured with [nixvim](https://github.com/nix-community/nixvim)
- 🦊 **Browser:** Firefox
- 📊 **Bar:** Waybar
- 🚀 **Launcher:** Ulauncher
- 🔔 **Notifications:** SwayNC and SwayOSD
- 📂 **Files:** Yazi
- 🔤 **Font:** Recursive Mono Casual Nerd Font
- 💻 **Machines:** a desktop with an NVIDIA card, and a ThinkPad T480

## Special thanks to

- [Stylix](https://github.com/nix-community/stylix), for making theming the whole system painless
- [nixvim](https://github.com/nix-community/nixvim), for letting me write my Neovim config in Nix
- [Home Manager](https://github.com/nix-community/home-manager)
- [Hyprland](https://hyprland.org) and [Pyprland](https://github.com/hyprland-community/pyprland)
- The [NixOS manual](https://nixos.org/manual/nixos/stable/)

## Commands to know

- Rebuild the system (`desktop` or `laptop`):

```bash
sudo nixos-rebuild switch --flake ~/.dotfiles#desktop
```

- Rebuild the home config:

```bash
home-manager switch --flake ~/.dotfiles#fionnbennett-desktop
```

- Update everything:

```bash
nix flake update --flake ~/.dotfiles
```

- Change the theme by setting `theme` in `flake.nix` to any file name in `modules/themes/themes/`, then rebuild both. For example:

```nix
theme = "catppuccin-mocha";
```

- `SUPER + R` reloads Waybar, Ulauncher, SwayNC and Hyprland without logging out. The rest of the keybinds are in `modules/hypr/binds.nix`.

## Installation

**These are my personal configs. They're set up for my own hardware, so they won't work perfectly out of the box.**

You'll need a working NixOS install with flakes enabled.

First, clone the repo to `~/.dotfiles` (a few keybinds expect it to live there):

```bash
git clone https://github.com/Pint-Sized/PureDots ~/.dotfiles
cd ~/.dotfiles
```

Next, replace my hardware config with your own:

```bash
sudo nixos-generate-config --show-hardware-config > system/hosts/desktop/hardware-configuration.nix
```

Then open `flake.nix` and change `systemSettings` and `userSettings` to suit you. The important ones are your hostname, timezone, username, name and email:

```nix
systemSettings = {
  system = "x86_64-linux";
  hostname = "your-hostname";
  timezone = "Europe/Dublin";
  locale = "en_IE.UTF-8";
};
```

Finally, build the system and your home config:

```bash
sudo nixos-rebuild switch --flake .#desktop
home-manager switch --flake .#fionnbennett-desktop
```

And that should be it! If something breaks, feel free to open an issue.

## Conclusion

This config is always a work in progress. You can see what I'm planning next in [`todo.md`](todo.md). Thanks for stopping by!
