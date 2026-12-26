{ pkgs, ... }:
{
  home.packages = with pkgs; [
    ## Better core utils
    # duf                               # disk information
    eza # ls replacement
    fd # find replacement
    # gping                             # ping with a graph
    gtrash # rm replacement, put deleted files in system trash
    # hexyl                             # hex viewer
    lsd # LSDeluxe
    man-pages # extra man pages
    ncdu # disk space
    ripgrep # grep replacement
    tldr

    ## Tools / useful cli
    android-tools # adb, fastboot and other Android utilities
    # aoc-cli                           # Advent of Code command-line tool
    # asciinema
    # asciinema-agg
    binwalk
    binsider
    bitwise # cli tool for bit / hex manipulation
    bore-cli # tunnel
    # broot                             # tree files view
    caligula # User-friendly, lightweight TUI for disk imaging
    exiftool # read and write meta information in files
    flashrom # identify, read, write, verify and erase flash chips
    gifsicle # GIF manipulation tool
    hyperfine # benchmarking tool
    # just                              # command runner (makefile like)
    # pastel                            # cli to manipulate colors
    # scooter                           # Interactive find and replace in the terminal
    # swappy                            # snapshot editing tool
    # tdf # cli pdf viewer
    # tokei                             # project line counter
    # translate-shell                   # cli translator
    # yt-dlp-light

    ## TUI
    docfd # fuzzy document finder
    # epy                               # ebook reader
    # gtt # google translate TUI
    lf # terminal file manager
    ranger # terminal file manager
    # toipe                             # typing test in the terminal
    # ttyper                            # cli typing test

    ## Monitoring / fetch
    # htop
    nitch # system fetch tool
    # onefetch # fetch utility for git repo
    # wavemon                           # monitoring for wireless network devices

    ## Fun / screensaver
    # asciiquarium-transparent
    # cbonsai
    # cmatrix
    # countryfetch
    # cowsay
    # figlet
    # fortune
    # lavat
    # lolcat
    # pipes
    # sl
    # tty-clock

    ## Utilities
    dig # DNS lookup
    docker # container runtime CLI
    entr # perform action when file change
    ffmpeg
    file # Show file information
    hexdump # hex dump viewer
    jq # JSON processor
    killall
    libnotify
    mimeo
    openssl
    pamixer # pulseaudio command line mixer
    pciutils # PCI utilities
    playerctl # controller for media players
    poweralertd
    # socat
    # udiskie                           # Automounter for removable media
    unzip
    usb-modeswitch # USB mode switching utility
    usbutils # USB utilities (lsusb, etc.)
    # wget
    # wl-clipboard                      # clipboard utils for wayland (wl-copy, wl-paste)
    xclip # clipboard manager
    xdg-utils
    xxd # hex viewer/editor

    # winetricks
    # wineWow64Packages.waylandFull
  ];
}
