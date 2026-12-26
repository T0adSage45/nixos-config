{ pkgs, ... }:
{
  services.pulseaudio.enable = false;
  services.pipewire = {
    enable = true;
    pulse.enable = true;

    alsa = {
      enable = true;
      support32Bit = true;
    };
  };
  hardware.alsa.enablePersistence = true;
  environment.systemPackages = with pkgs; [ alsa-utils ]; # pulseaudioFull
}
