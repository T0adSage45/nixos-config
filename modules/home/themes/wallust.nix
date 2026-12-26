{
  config,
  lib,
  pkgs,
  ...
}:
let
  wallpaper = "${config.home.homeDirectory}/Pictures/wallpapers/wallpaper";
  fallbackWallpaper = "${../../../assets/kyog.jpg}";
  wallust = "${pkgs.wallust}/bin/wallust";
in
{
  home.packages = [ pkgs.wallust ];

  xdg.configFile = {
    "wallust/wallust.toml".source = ./wallust/wallust.toml;

    "wallust/templates/hyprland.conf".source = ./wallust/templates/hyprland.conf;
    "wallust/templates/hyprlock-colors.conf".source =
      ./wallust/templates/hyprlock-colors.conf;
    "wallust/templates/kitty.conf".source = ./wallust/templates/kitty.conf;
    "wallust/templates/alacritty.toml".source = ./wallust/templates/alacritty.toml;
    "wallust/templates/fzf.opts".source = ./wallust/templates/fzf.opts;
    "wallust/templates/colors.sh".source = ./wallust/templates/colors.sh;
    "wallust/templates/tmux.conf".source = ./wallust/templates/tmux.conf;
    "wallust/templates/waybar.css".source = ./wallust/templates/waybar.css;
    "wallust/templates/rofi.rasi".source = ./wallust/templates/rofi.rasi;
    "wallust/templates/swaync.css".source = ./wallust/templates/swaync.css;
    "wallust/templates/micro.micro".source = ./wallust/templates/micro.micro;
    "wallust/templates/btop.theme".source = ./wallust/templates/btop.theme;
    "wallust/templates/cava.config".source = ./wallust/templates/cava.config;
  };

  home.activation.wallustTheme = lib.hm.dag.entryAfter [ "linkGeneration" ] ''
    run mkdir -p \
      "$HOME/.cache/wallust" \
      "$HOME/.config/waybar" \
      "$HOME/.config/rofi" \
      "$HOME/.config/swaync" \
      "$HOME/.config/micro/colorschemes" \
      "$HOME/.config/btop/themes" \
      "$HOME/.config/cava"

    wallpaper="${wallpaper}"
    if [ ! -f "$wallpaper" ]; then
      wallpaper="${fallbackWallpaper}"
    fi

    if ! ${wallust} run --skip-sequences --quiet "$wallpaper"; then
      ${wallust} run --skip-sequences --quiet "${fallbackWallpaper}" || true
    fi
  '';
}
