{ ... }:
{
  wayland.windowManager.hyprland.settings = {
    windowrule = [
      "match:class ^(Viewnior)$, float on"
      "match:class ^(imv)$, float on"
      "match:class ^(mpv)$, float on"
      "match:class ^(Aseprite)$, tile on"
      "match:class ^(Audacious)$, float on"
      "match:class ^(rofi)$, pin on"
      "match:class ^(waypaper)$, pin on"
      "match:title ^(Transmission)$, float on"
      "match:title ^(Volume Control)$, float on"
      "match:title ^(Firefox — Sharing Indicator)$, float on"
      "match:title ^(Firefox — Sharing Indicator)$, move 0 0"
      "match:title ^(Volume Control)$, size 700 450"
      "match:title ^(Volume Control)$, move 40 55%"

      "match:title ^(Picture-in-Picture)$, float on"
      "match:title ^(Picture-in-Picture)$, opacity 1.0 override 1.0 override"
      "match:title ^(Picture-in-Picture)$, pin on"
      "match:title ^(.*imv.*)$, opacity 1.0 override 1.0 override"
      "match:title ^(.*mpv.*)$, opacity 1.0 override 1.0 override"
      "match:class (Aseprite)$, opacity 1.0 override 1.0 override"
      "match:class (Unity)$, opacity 1.0 override 1.0 override"
      "match:class (brave)$, opacity 1.0 override 1.0 override"
      "match:class (evince)$, opacity 0.95 override 1.0 override"
      "match:class (Alacritty)$, opacity 0.95 override 1.0 override"
      "match:class ^(brave)$, workspace 1 silent"
      "match:class ^(kitty)$, workspace 2 silent"
      "match:class ^(Alacritty)$, workspace 2 silent"
      "match:class ^(obsidian)$, workspace 3 silent"
      "match:class ^(nemo)$, workspace 4"
      "match:class ^(Audacious)$, workspace 5"
      "match:class ^(Spotify)$, workspace 5"
      "match:class ^(Gimp-2.10)$, workspace 6"
      "match:class ^(com.obsproject.Studio)$, workspace 7"
      "match:class ^(telegram)$, workspace 8"
      "match:class ^(WebCord)$, workspace 10"
      "match:class ^(mpv)$, idle_inhibit focus"
      "match:class ^(firefox)$, idle_inhibit fullscreen"
      "match:class ^(org.gnome.Calculator)$, float on"
      "match:class ^(waypaper)$, float on"
      "match:class ^(zenity)$, float on"
      "match:class ^(zenity)$, size 850 500"
      "match:class ^(SoundWireServer)$, size 725 330"
      "match:class ^(org.gnome.FileRoller)$, float on"
      "match:class ^(org.pulseaudio.pavucontrol)$, float on"
      "match:class ^(SoundWireServer)$, float on"
      "match:class ^(.sameboy-wrapped)$, float on"
      "match:class ^(file_progress)$, float on"
      "match:class ^(confirm)$, float on"
      "match:class ^(dialog)$, float on"
      "match:class ^(download)$, float on"
      "match:class ^(notification)$, float on"
      "match:class ^(error)$, float on"
      "match:class ^(confirmreset)$, float on"
      "match:title ^(Open File)$, float on"
      "match:title ^(File Upload)$, float on"
      "match:title ^(branchdialog)$, float on"
      "match:title ^(Confirm to replace files)$, float on"
      "match:title ^(File Operation Progress)$, float on"

      "match:class ^(xwaylandvideobridge)$, opacity 0.0 override"
      "match:class ^(xwaylandvideobridge)$, no_anim on"
      "match:class ^(xwaylandvideobridge)$, no_initial_focus on"
      "match:class ^(xwaylandvideobridge)$, max_size 1 1"
      "match:class ^(xwaylandvideobridge)$, no_blur on"

      "match:float true, max_size 1111 700"

      # Remove context menu transparency in chromium-based apps
      "match:class ^()$, match:title ^()$, opaque on"
      "match:class ^()$, match:title ^()$, no_shadow on"
      "match:class ^()$, match:title ^()$, no_blur on"
    ];

    layerrule = [
      # "match:namespace vicinae, dim_around on"
      "match:namespace rofi, dim_around on"
      "match:namespace swaync-control-center, dim_around on"
    ];

    workspace = [
      "w[t1],gapsout:2,gapsin:2"
      "w[tg1],gapsout:2,gapsin:2"
      "f[1],gapsout:2,gapsin:2"
    ];

  };
}
