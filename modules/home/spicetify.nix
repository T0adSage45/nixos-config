{ pkgs, inputs, ... }:

let
  spicePkgs = inputs.spicetify-nix.legacyPackages.${pkgs.stdenv.system};
in
{
  imports = [ inputs.spicetify-nix.homeManagerModules.spicetify ];

  programs.spicetify = {
    enable = true;
    theme = spicePkgs.themes.text;

    enabledExtensions = with spicePkgs.extensions; [
      keyboardShortcut
      shuffle
      seekSong
      hidePodcasts
      adblock
      volumePercentage
      queueTime
      autoSkipVideo
      playNext
    ];
  };
}
