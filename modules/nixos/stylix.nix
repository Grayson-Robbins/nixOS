{ pkgs, lib, config, ... }:
let
  themes = {
    gruvbox-dark-medium = "${pkgs.base16-schemes}/share/themes/gruvbox-dark-medium.yaml";
    wallpaper-based = null;
    gruvbox-light-medium = "${pkgs.base16-schemes}/share/themes/gruvbox-light-medium.yaml";
  };

  wallpapers = [
    ./Nature_Wallpaper.jpg
  ];

  cursors = {
    default = {
      package = pkgs.bibata-cursors;
      name = "Bibata-Modern-Ice";
    };
  };

  cfg = config.my-stylix;
in
{

  options.my-stylix = {
    enable = lib.mkEnableOption "customized Stylix configuration";

    theme = lib.mkOption {
      type = lib.types.enum (builtins.attrNames themes);
      default = "wallpaper-based";
      description = "The selected base16-scheme theme for stylix.";
    };

    wallpaper = lib.mkOption {
      type = lib.types.enum wallpapers;
      default = ./Nature_Wallpaper.jpg;
      description = "Wallpaper image used by stylix config.";
    };

    cursor = lib.mkOption {
      type = lib.types.enum (builtins.attrNames cursors);
      default = "default";
      description = "The selected cursor used by Stylix.";
    };
  };

  config = lib.mkIf cfg.enable {
    stylix.enable = true;
    stylix.base16Scheme = themes."${(cfg.theme)}";
    stylix.image = cfg.wallpaper;
    #stylix.cursor.package = cursors."${cfg.cursor}".package;
    #stylix.cursor.name = cursors."${cfg.cursor}".name;
  };
}
