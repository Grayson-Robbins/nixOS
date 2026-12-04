let
  barHeight = 24;
  barSpacing = 24;
in
{
  programs.waybar.settings.main = {
    layer = "top";
    position = "top";
    height = barHeight;
    spacing = barSpacing;

    modules-left = [ 
      "group/cpu-stats"
      "group/resource-usage"
      "group/network-stats"
    ];

    modules-center = [ 
      "clock"
    ];

    modules-right = [ 
      "group/control-panel"
    ];

    "group/resource-usage" = {
      orientation = "vertical";
      modules = [
        "custom/gpu-usage" 
        "memory"
      ];
    };

    "group/resource-temp" = {
      orientation = "vertical";
      justify = "left";
      align = "left";
      modules = [
        "temperature#cpu-core"
        #"temperature#cpu-socket"
        "temperature#gpu-junction"
      ];
    };
  };
}
