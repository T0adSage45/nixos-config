{ ... }:
{
  programs.bash = {
    enable = true;
    shellAliases = {
      dvim = "NVIM_APPNAME=dvim nvim";
    };
  };
}
