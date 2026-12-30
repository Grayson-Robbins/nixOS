{ lib, ... }:

{
  options.gaming."vintagestory-server" = {
    enable = lib.mkEnableOption "Vintage Story Dedicated Server";

    dataDir = lib.mkOption {
      type = lib.types.path;
      default = "/var/lib/vintagestory";
      description = "Directory where world data, logs, and config are stored.";
    };

    configJson = lib.mkOption {
      type = lib.types.str;
      default = ''
        {
          "maxPlayers": 16,
          "serverPort": 42420
        }
      '';
      description = "Contents of server's config.json file.";
    };

    whitelist = lib.mkOption {
      type = lib.types.listOf lib.types.str;
      default = [ "Nomad7824" ];
      description = "List of players to add to the server whitelist.";
    };
  };
}
