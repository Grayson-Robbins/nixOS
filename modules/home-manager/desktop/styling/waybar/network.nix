{ pkgs, ... }:
{
  home.packages = with pkgs; [
    wpa_supplicant
    networkmanager
  ];

  programs.waybar.settings.main = {
    network = {
      interval = 2;
      format = "IP: {ipaddr} ↓ {bandwidthDownBytes}  ↑ {bandwidthUpBytes}";
      tooltip-format = ''
        {ifname}\n
        IP: {ipaddr}\n
        Gateway: {gwaddr}\n
        ↓ {bandwidthDownBytes}/s\n
        ↑ {bandwidthUpBytes}/s
      '';
    }; 
    "network#ip" = {
      interval = 2;
      format = "IP: {ipaddr}";
      tooltip-format = ''
        {ifname}\n
        IP: {ipaddr}\n
        Gateway: {gwaddr}\n
        ↓ {bandwidthDownBytes}/s\n
        ↑ {bandwidthUpBytes}/s
      '';
    }; 
    "network#bandwidth" = {
      interval = 2;
      format = "↓ {bandwidthDownBytes}  ↑ {bandwidthUpBytes}";
      tooltip = false;
    };

    "group/network-stats" = {
      orientation = "vertical";
      modules = [
        "network#ip"
        "network#bandwidth"
      ];
    };
  };
}
