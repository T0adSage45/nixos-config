{ config, ... }:
{
  programs.kitty = {
    enable = true;

    settings = {
      include = "${config.xdg.cacheHome}/wallust/kitty.conf";

      window_padding_width = 5;
      hide_window_decorations = "yes";
      font_size = 12;
      confirm_os_window_close = 0;
      enable_audio_bell = false;
      mouse_hide_wait = 40;

      # Transparency
      background_opacity = 0.90;
    };
    keybindings = {
      "ctrl+shift+left" = "no_op";
      "ctrl+shift+right" = "no_op";
    };
  };
}
