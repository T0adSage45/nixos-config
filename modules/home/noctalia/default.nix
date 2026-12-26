{ lib, pkgs, ... }:
{
  home.packages = [ pkgs.noctalia-shell ];

  # Seed a basic config without overwriting runtime changes made by Noctalia.
  home.activation.seedNoctaliaConfig = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    config_dir="$HOME/.config/noctalia"
    config_file="$config_dir/settings.json"

    if [ ! -e "$config_file" ]; then
      ${pkgs.coreutils}/bin/mkdir -p "$config_dir"
      cat > "$config_file" <<'JSON'
{
  "general": {
    "radiusRatio": 0.8
  },
  "bar": {
    "position": "top",
    "density": "comfortable",
    "showCapsule": true,
    "floating": false
  },
  "dock": {
    "enabled": false
  },
  "notifications": {
    "enabled": true
  },
  "wallpaper": {
    "enabled": false
  },
  "location": {
    "weatherEnabled": false
  },
  "colorSchemes": {
    "darkMode": true,
    "useWallpaperColors": false
  }
}
JSON
    fi
  '';
}
