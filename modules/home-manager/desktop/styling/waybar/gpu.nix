{ pkgs, ... }:
{
  home.packages = with pkgs; [
    gpu-usage-waybar
  ];

  programs.waybar.settings.main = {
    "group/gpu-stats" = {
      orientation = "vertical";
      modules = [
        "custom/gpu-usage" 
        "temperature#gpu-junction" 
      ];
    };

    "custom/gpu-usage" = {
      format = "GPU%|VRAM%: {} {icon}";
      exec = "gpu-usage-waybar";
      "return-type" = "json";
      "format-icons" = "󰾲";
    };

    "temperature#gpu-junction" = {
      hwmon-path = "/sys/devices/pci0000:00/0000:00:03.1/0000:09:00.0/0000:0a:00.0/0000:0b:00.0/hwmon/hwmon0/temp2_input";
      format = "GPU Junction: {temperatureC}°C";
      tooltip = false;
    };
  };
}
