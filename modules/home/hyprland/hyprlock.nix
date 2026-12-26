{ host, config, ... }:
{
  programs.hyprlock = {
    enable = true;

    settings = {
      source = "${config.xdg.cacheHome}/wallust/hyprlock-colors.conf";

      general = {
        hide_cursor = true;
        ignore_empty_input = true;
        fractional_scaling = 0;
      };

      background = [
        {
          path = "${../../../assets/kyomi.png}";

          color = "$wallust_bg";
          blur_passes = 2;
          vibrancy_darkness = 0.0;
        }
      ];

      shape = [
        # User box
        {
          size = "300, 50";

          rounding = 0;
          border_size = 2;
          color = "$wallust_surface";
          border_color = "$wallust_border";

          position = "0, ${if host == "laptop" then "120" else "270"}";
          halign = "center";
          valign = "bottom";
        }
      ];

      label = [
        # Time
        {
          text = ''cmd[update:1000] echo "$(date +'%k:%M')"'';

          font_size = 115;
          font_family = "Maple Mono Bold";

          shadow_passes = 3;
          color = "$wallust_fg";

          position = "0, ${if host == "laptop" then "-25" else "-150"}";
          halign = "center";
          valign = "top";
        }
        # Date
        {
          text = ''cmd[update:1000] echo "- $(date +'%A, %B %d') -" '';

          font_size = 18;
          font_family = "Maple Mono";

          shadow_passes = 3;
          color = "$wallust_fg";

          position = "0, ${if host == "laptop" then "-225" else "-350"}";
          halign = "center";
          valign = "top";
        }
        # Username
        {
          text = "  $USER";

          font_size = 15;
          font_family = "Maple Mono Bold";

          color = "$wallust_fg_solid";

          position = "0, ${if host == "laptop" then "134" else "284"}";
          halign = "center";
          valign = "bottom";
        }
      ];

      input-field = [
        {
          size = "300, 50";
          rounding = 0;
          outline_thickness = 2;

          dots_spacing = 0.4;

          font_color = "$wallust_fg";
          font_family = "Maple Mono Bold";

          outer_color = "$wallust_border";
          inner_color = "$wallust_surface";
          check_color = "$wallust_green";
          fail_color = "$wallust_red";
          capslock_color = "$wallust_accent";
          bothlock_color = "$wallust_accent";

          hide_input = false;
          fade_on_empty = false;
          placeholder_text = "<i>Enter Password</i>";

          position = "0, ${if host == "laptop" then "50" else "200"}";
          halign = "center";
          valign = "bottom";
        }
      ];

      animation = [ "inputFieldColors, 0" ];
    };
  };
}
