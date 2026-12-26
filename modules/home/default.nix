{ ... }:
{
  # Keep generated files in ~/.config instead of polluting $HOME.
  xdg.enable = true;
  home.preferXdgDirectories = true;

  imports = [
    ./alacritty.nix # terminal
    ./bat.nix # better cat command
    # ./bash.nix # disabled: Home Manager bash always writes ~/.bashrc etc.
    # ./blueman.nix
    ./browser.nix # firefox based browser
    ./btop.nix
    ./cava.nix
    ./fastfetch.nix # fetch tool
    # ./flow.nix
    ./fzf.nix # fuzzy finder
    ./git.nix # version control
    ./gnome.nix # gnome apps
    ./gtk.nix # gtk theme
    ./hyprland # window manager
    ./kitty.nix
    ./lazygit.nix
    ./micro.nix
    ./nvim # neovim editor
    ./nemo.nix
    ./noctalia
    ./obsidian.nix
    ./p10k/p10k.nix # shell prompt
    ./packages # other packages
    ./rofi/rofi.nix # launcher
    ../../scripts/scripts.nix
    ./spicetify.nix
    # ./swaylock.nix
    ./ssh.nix
    ./swaync/swaync.nix
    # ./vicinae/vicinae.nix
    ./themes
    ./tmux.nix
    ./waypaper.nix # GUI wallpaper picker
    ./waybar
    ./swayosd.nix # on-screen display for volume/brightness
    ./xdg-mimes.nix # xdg config
    ./zsh # shell
  ];
}
