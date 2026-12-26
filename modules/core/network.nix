{ ... }:
{
  networking = {
    hostName = "myoboku";
    networkmanager = {
      enable = true;
      # wifi.powersave = false;
      dns = "default";
    };
    firewall = {
      enable = true;
      allowedTCPPorts = [
        # 22
        # 80
        # 443
        # 59010
        # 59011
      ];
      allowedUDPPorts = [
        # 59010
        # 59011
      ];
    };
  };

  # environment.systemPackages = with pkgs; [ networkmanagerapplet ];
}
