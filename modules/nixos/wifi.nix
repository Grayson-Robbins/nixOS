{ config, lib, ... }:
let
  cfg = config.wifi;

in
{
  options.wifi = {
    enable = lib.mkEnableOption "WiFi support";
    secretsDirPath = lib.mkOption {
      type = lib.types.nullOr lib.types.str;
      default = null;
      description = "Absolute directory containing secrets files";
    };
    ssid = lib.mkOption {
      type = lib.types.nullOr lib.types.str;
      default = null;
      description = "Name of the WiFi network";
    };
  };

  config = lib.mkIf (
    cfg.enable && 
    cfg.secretsDirPath != null &&
    builtins.isString cfg.secretsDirPath &&
    cfg.secretsDirPath != "" &&
    lib.hasPrefix "/" cfg.secretsDirPath &&
    cfg.ssid != null &&
    builtins.isString cfg.ssid &&
    cfg.ssid != ""
  ) {

    networking.wireless = {
      enable = true;
      secretsFile = "${cfg.secretsDirPath}/wifi"; # Get wifi password from secrets file to avoid committing it publicly
      networks = {
        "${cfg.ssid}".pskRaw = "ext:home_psk"; # Pull value from secrets file with name "home_psk"
      };
    };
  };
}

