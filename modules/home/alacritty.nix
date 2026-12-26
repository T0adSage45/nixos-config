{ config, ... }:
{
  programs.alacritty = {
    enable = true;
    settings = {
      general.import = [ "${config.xdg.cacheHome}/wallust/alacritty.toml" ];
      window = {
        decorations = "none";
        padding = {
          x = 5;
          y = 5;
        };
      };
      font = {
        size = 9;
        normal.family = "JetBrainsMono Nerd Font";
        bold.family = "JetBrainsMono Nerd Font";
        italic.family = "JetBrainsMono Nerd Font";
        bold_italic.family = "JetBrainsMono Nerd Font";
      };
    };
  };
}
