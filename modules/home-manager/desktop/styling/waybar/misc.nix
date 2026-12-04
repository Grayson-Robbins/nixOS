{ pkgs, ... }:
{
  home.packages = with pkgs; [
    power-profiles-daemon
    pavucontrol
  ];
  
  programs.waybar.settings.main = {
    clock = {
      format = "{:%Y-%m-%d | %H:%M}";
      format-alt = "{:%Y-%m-%d}";
      tooltip-format = "{:%Y-%m-%d | %H:%M}";
      font = "Monospace 10";
      color = "#ffffff";
    };


    "group/control-panel" = {
      orientation = "vertical";
      justify = "right";
      spacing = 8;
      modules = [
        "tray"
        "pulseaudio"
      ];
    };

    pulseaudio = {
      format = "Volume: {volume}%";
      on-click = "pavucontrol";
    };

    tray = { spacing = 10; };
    
    memory = { 
      format = "RAM: {}% ({used} MiB)"; 
      tooltip = false;
    };
  };
}
