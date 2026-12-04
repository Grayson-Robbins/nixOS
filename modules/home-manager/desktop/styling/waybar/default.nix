{ pkgs, ... }:
{
  imports = [
    ./layout.nix
    ./cpu.nix
    ./gpu.nix
    ./network.nix
    ./misc.nix
    ./style.nix
  ];

  programs.waybar = {
    enable = true;
    package = pkgs.waybar;
    systemd.enable = true;
  };
}
