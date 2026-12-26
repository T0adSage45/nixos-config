{
  inputs,
  lib,
  pkgs,
  ...
}:
{
  programs.hyprland = {
    enable = true;
  };

  # The previous working generation did not give Hyprland CAP_SYS_NICE.
  # The current nixpkgs module adds security.wrappers.Hyprland with that
  # capability, which every app launched by Hyprland inherits. The
  # unprivileged xdg-desktop-portal then fails to inspect
  # /proc/<pid>/root (AccessDenied), breaking ScreenCast and xdg-open.
  # Drop the wrapper capability to match the older generation's behavior.
  security.wrappers.Hyprland.capabilities = lib.mkForce "";

  xdg.portal = {
    enable = true;
    xdgOpenUsePortal = true;
    config = {
      common.default = [ "gtk" ];
      hyprland.default = [
        "gtk"
        "hyprland"
      ];
    };
    extraPortals = with pkgs; [ xdg-desktop-portal-gtk ];
  };
}
