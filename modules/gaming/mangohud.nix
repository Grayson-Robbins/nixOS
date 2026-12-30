{ lib, pkgs, config, ... }:
let 
  cfg = config.gaming.mangohud;
  mangoHudConfig = pkgs.writeText "MangoHud.conf" ''
      preset=3

      vram
      ram
      swap

      gpu_temp
      gpu_junction_temp
      gpu_mem_temp
      gpu_efficiency

      cpu_temp

      fps
      show_fps_limit
      resolution
      display_server

      toggle_hud="~"
  '';
in
{
  options.gaming.mangohud.enable = lib.mkEnableOption "MangoHud";

  config = lib.mkIf cfg.enable {
    environment.sessionVariables = {
      MANGOHUD = 1; # Needed to enable MangoHud properly?
      MANGOHUD_CONFIGFILE = mangoHudConfig;
    };

    environment.systemPackages = with pkgs; [
      mangohud
    ];
  };
}

