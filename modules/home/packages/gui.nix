{ pkgs, ... }:
{
  home.packages = with pkgs; [
    ## Multimedia
    # amberol # music player
    # audacity
    # media-downloader
    # obs-studio
    # pavucontrol
    # soundwireserver
    # video-trimmer
    # vlc

    ## Graphics
    # gimp
    # krita
    # mypaint

    ## Office
    # gnome-calculator
    # libreoffice
    sioyek # PDF viewer

    ## Utility
    # blanket # background noise player
    # dconf-editor
    # gnome-disk-utility
    # popsicle
    # zenity

    ## Level editor
    # ldtk
    tiled

    ## --- GUI Apps ---
    blender
    ghidra
    godot
    imv # Image viewer (GUI)
    mission-center
    mpv # Media player (GUI)
    pavucontrol # Audio settings GUI
    swappy # Screenshot editing tool
    vlc # Video player
    woomer

    ## --- GUI Utilities ---
    bleachbit # System cleaner
    telegram-desktop # Messaging app
    vscode # Visual Studio Code editor
    zenity # Simple dialogs

    ## --- Gaming ---
    # steam
    # lutris
    qbittorrent
    # spotify

    ## --- 🌐 API / Networking Tools ---
    # bruno # API client
    # postman # API testing tool
    # beekeeper-studio # (Commented out) Database client

    ## --- 🆕 New ---
    # anki-bin # Flashcards
    # gimp3
  ];
}
