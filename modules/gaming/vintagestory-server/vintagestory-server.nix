{ config, lib, pkgs, ... }:

let
  vsServerPkg = pkgs.callPackage ./vintagestory-server-package.nix {};
  startScript = "${pkgs.dotnetCorePackages.runtime_8_0}/bin/dotnet ${vsServerPkg}/VintagestoryServer.dll";
  cfg = config.gaming;
  portsList = [ 42420 ];
  user = "vintagestory";
  group = "vintagestory";
  dataDir = config.gaming.vintagestory-server.dataDir;
in
{
  config = lib.mkIf (cfg.vintagestory.enable && cfg.vintagestory-server.enable) {

    # --- User & Group ---
    users.groups."${group}" = {};
    networking.firewall = {
      allowedTCPPorts = portsList;
      allowedUDPPorts = portsList; 
    };

    users.users."${user}" = {
      isSystemUser = true;
      group = group;
      home = dataDir;
      createHome = true;
      shell = pkgs.bash;
    };

    # --- Ensure data directory, config.json, and servercommands.txt exist ---
    systemd.tmpfiles.rules = [
  "d ${dataDir} 0750 ${user} ${group} -"
  "f ${dataDir}/config.json 0640 ${user} ${group} - ${config.gaming.vintagestory-server.configJson}"
  "d ${dataDir}/.config/VintagestoryData 0750 ${user} ${group} -"
  "f ${dataDir}/.config/VintagestoryData/servercommands.txt 0640 ${user} ${group} - /serverconfig whitelistmode off\n/serverconfig addplayer Nomad7824"
];


    # --- Systemd Service ---
    systemd.services.vintagestory-server = {
      description = "Vintage Story Dedicated Server";
      after = [ "network.target" ];
      wantedBy = [ "multi-user.target" ];

      serviceConfig = {
        User = user;
        Group = group;
        WorkingDirectory = dataDir;

        # Bind to both IPv4 and IPv6 (::) to allow external connections
        ExecStart = startScript;

        Restart = "always";
        RestartSec = 5;

        # Network access settings - make sure these aren't restrictive
        PrivateNetwork = false;
        RestrictAddressFamilies = [ 
          "AF_INET" 
          "AF_INET6" 
        ];
      };
    };
  };
}

