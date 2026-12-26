{ ... }:
{
    imports = [
        # ./bluetooth.nix
        ./bootloader.nix
        ./fonts.nix
        ./hardware.nix
        ./network.nix
        ./nh.nix
        ./pipewire.nix
        ./program.nix
        # ./qmk.nix
        ./security.nix
        ./services.nix
        # ./steam.nix
        ./system.nix
        ./user.nix
        # ./virtualisation.nix
        ./wayland.nix
        ./xremap.nix
    ];
}
