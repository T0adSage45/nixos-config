{ pkgs, user, ... }:
{
  # Point zsh at its XDG config directory before it looks for ~/.zshenv.
  environment.sessionVariables = {
    ZDOTDIR = "/home/${user}/.config/zsh";
    GTK2_RC_FILES = "/home/${user}/.config/gtk-2.0/gtkrc";
  };

  programs = {

    obs-studio.enable = true;

    dconf.enable = true;
    zsh.enable = true;

    # /etc/zshenv always runs, even if the session environment was already
    # imported, so make sure ZDOTDIR is set before zsh looks for .zshenv.
    zsh.shellInit = ''
      export ZDOTDIR="/home/${user}/.config/zsh"
    '';

    # Keep the bash alias in /etc/bashrc instead of generating ~/.bashrc.
    bash.shellAliases.dvim = "NVIM_APPNAME=dvim nvim";

    gnupg.agent = {
      enable = true;
      enableSSHSupport = true;
    };

    appimage.enable = true;

    nix-ld = {
      enable = true;
      libraries = with pkgs; [ ];
    };
  };
}
