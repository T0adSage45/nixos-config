{ pkgs, ... }:
{
  programs.bat = {
    enable = true;
    config = {
      pager = "less -FR";
      theme = "ansi";
    };
    # extraPackages = with pkgs.bat-extras; [
    #   batman
    #   batpipe
    #   batgrep
    #   # batdiff
    # ];
  };
}
