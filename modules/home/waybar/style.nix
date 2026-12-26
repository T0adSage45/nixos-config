{ ... }:
{
  programs.waybar.style = ''
    @import url("colors.css");

    * {
      border: none;
      border-radius: 4px;
      padding: 0;
      margin: 0;
      font-family: "Maple Mono";
      font-weight: bold;
      opacity: 5.3;
      font-size: 9px;
    }

    window#waybar {
      background: @bg-alt;
      border: 1px solid @border;
    }

    tooltip {
      border: 1px solid @border;
    }
    tooltip label {
      margin: 2px;
      color: @fg;
    }

    #workspaces {
      padding-left: 1px;
    }
    #workspaces button {
      color: @yellow;
      padding-left: 1px;
      padding-right: 1px;
      margin-right: 1px;
    }
    #workspaces button.empty {
      color: @fg;
    }
    #workspaces button.active {
      color: @orange;
    }

    #clock {
      color: @fg;
    }

    #tray {
      margin-left: 5px;
      color: @fg;
    }
    #tray menu {
      background: @bg-alt;
      border: 1px solid @border;
      padding: 3px;
    }
    #tray menuitem {
      padding: 1px;
    }

    #pulseaudio, #network, #cpu, #memory, #disk, #battery, #language, #custom-notification {
      padding-left: 3px;
      padding-right: 3px;
      margin-right: 3px;
      color: @fg;
    }

    #pulseaudio, #language {
      margin-left: 3px;
    }

    #cpu {
      color: @green;
    }
    #memory {
      color: @cyan;
    }
    #disk {
      color: @orange;
    }
    #network {
      color: @magenta;
    }
    #pulseaudio {
      color: @blue;
    }
    #battery {
      color: @yellow;
    }
    #language {
      color: @yellow;
    }

    #custom-notification {
      margin-left: 3px;
      padding-right: 2px;
      margin-right: 3px;
      color: @red;
    }

    #custom-launcher {
      font-size: 9px;
      color: @fg;
      font-weight: bold;
      margin-left: 3px;
      padding-right: 3px;
    }
  '';
}
