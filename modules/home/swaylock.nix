{ pkgs, config, ... }:
{
  programs.swaylock = {
    enable = true;

    package = pkgs.swaylock-effects;

    settings = {
      clock = true;
      daemonize = true;
      # timestr="%H:%M";
      datestr = "";
      screenshots = true;
      ignore-empty-password = true;

      indicator = true;
      indicator-radius = 111;
      indicator-thickness = 9;

      effect-blur = "7x5";
      effect-vignette = "0.75:0.75";
      effect-pixelate = 5;

      font = "Maple Mono";

      text-wrong-color = "${config.colorScheme.palette.base05}FF";
      text-ver-color = "${config.colorScheme.palette.base05}FF";
      text-clear-color = "${config.colorScheme.palette.base05}FF";
      key-hl-color = "${config.colorScheme.palette.base0A}FF";
      bs-hl-color = "${config.colorScheme.palette.base08}FF";
      ring-clear-color = "${config.colorScheme.palette.base09}FF";
      ring-wrong-color = "${config.colorScheme.palette.base08}FF";
      ring-ver-color = "${config.colorScheme.palette.base0B}FF";
      ring-color = "${config.colorScheme.palette.base0C}FF";
      line-clear-color = "FFFFFF00";
      line-ver-color = "FFFFFF00";
      line-wrong-color = "FFFFFF00";
      separator-color = "FFFFFF00";
      line-color = "FFFFFF00";
      text-color = "${config.colorScheme.palette.base05}FF";
      inside-color = "${config.colorScheme.palette.base02}DD";
      inside-ver-color = "${config.colorScheme.palette.base02}DD";
      inside-clear-color = "${config.colorScheme.palette.base02}DD";
      inside-wrong-color = "${config.colorScheme.palette.base02}DD";
      layout-bg-color = "FFFFFF00";
      layout-text-color = "${config.colorScheme.palette.base05}FF";
    };
  };
}
