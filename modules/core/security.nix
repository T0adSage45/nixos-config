{ ... }:
{
  security = {
    rtkit.enable = true;
    sudo.enable = true;
    # pam.services = {
    #   hyprlock = { };
    #   swaylock = { };
    # };
  };
}
