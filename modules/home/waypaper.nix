{ pkgs, config, ... }:
{
  home.packages = (
    with pkgs;
    [
      waypaper
      # waypaper requires at least one known backend to launch; actual wallpaper
      # setting is delegated to wall-change (awww) through post_command below.
      swaybg
      # mpvpaper
    ]
  );

  xdg.configFile."waypaper/config.ini".text = ''
    [Settings]
    language = en
    folder = ~/Pictures/wallpapers/others
    monitors = All
    wallpaper = ~/Pictures/wallpapers/others/1.jpg
    backend = none
    fill = fill
    sort = name
    color = #${config.colorScheme.palette.base00}
    subfolders = true
    show_hidden = False
    show_gifs_only = False
    post_command = ln -sf $wallpaper "$HOME/Pictures/wallpapers/wallpaper" && wall-change "$HOME/Pictures/wallpapers/wallpaper"; pkill .waypaper-wrapp || true
    number_of_columns = 3
    use_xdg_state = False
  '';
}
