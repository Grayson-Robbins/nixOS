# modules/home-manager/desktop/styling/waybar/cpu.nix
{
  programs.waybar.settings.main = {
    "group/cpu-stats" = {
      orientation = "vertical";
      modules = [
        "cpu" 
        "temperature#cpu-core" 
        #"temperature#cpu-socket" 
      ];
    };

    cpu = {
      format = "CPU: {usage}%";
      tooltip = true;
      background-color = "#222222";
      foreground-color = "#00ff00";
    };

    "temperature#cpu-core" = {
      hwmon-path = "/sys/devices/platform/PNP0C14:02/wmi_bus/wmi_bus-PNP0C14:02/466747A0-70EC-11DE-8A39-0800200C9A66-4/hwmon/hwmon3/temp1_input";
      format = "CPU Core: {temperatureC}°C";
      tooltip = false;
    };

    "temperature#cpu-socket" = {
      hwmon-path = "/sys/devices/platform/PNP0C14:02/wmi_bus/wmi_bus-PNP0C14:02/466747A0-70EC-11DE-8A39-0800200C9A66-4/hwmon/hwmon3/temp2_input";
      format = "CPU Socket: {temperatureC}°C";
      tooltip = false;
    };
  };
}
