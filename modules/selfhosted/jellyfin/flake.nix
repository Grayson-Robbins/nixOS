{
  description = "Jellyfin rootless Docker deployment for Home Manager";

  outputs = { ... }: {
    homeManagerModules.default = { config, lib, pkgs, ... }:
      let
        cfg = config.services.jellyfin;
        dataDir = "${config.home.homeDirectory}/jellyfin";

        composeFile = pkgs.writeText "jellyfin-compose.yaml" ''
          services:
            jellyfin:
              image: jellyfin/jellyfin
              container_name: jellyfin
              # Optional - specify the uid and gid you would like Jellyfin to use instead of root
              #user: 996:996
              ports:
                - "8096:8096"
                - 7359:7359/udp
          
              devices:
                  - /dev/dri:/dev/dri
              group_add:
                  - "303"
                  - "26"
          
              volumes:
                - ./config:/config
                - ./cache:/cache
                - type: bind
                  source: ./media/movies
                  target: /media/movies
                  read_only: true
                - type: bind
                  source: ./media/tv
                  target: /media/tv
                  read_only: true
                - type: bind
                  source: ./media/youtube
                  target: /media/youtube
                  read_only: true
                # Optional - extra fonts to be used during transcoding with subtitle burn-in
                #- type: bind
                #source: /path/to/fonts
                #target: /usr/local/share/fonts/custom
                #read_only: true
              restart: 'unless-stopped'
              # Optional - alternative address used for autodiscovery
              #environment:
              #- JELLYFIN_PublishedServerUrl=http://example.com
              # Optional - may be necessary for docker healthcheck to pass if running in host network mode
              #extra_hosts:
              #- 'host.docker.internal:host-gateway'
        '';

        composeUp = pkgs.writeShellScript "jellyfin-compose-up" ''
          set -eu
          export DOCKER_HOST="unix://$XDG_RUNTIME_DIR/docker.sock"
          exec ${pkgs.docker}/bin/docker compose \
            --project-directory ${dataDir} \
            -f ${composeFile} \
            up -d
        '';

        composeDown = pkgs.writeShellScript "jellyfin-compose-down" ''
          set -eu
          export DOCKER_HOST="unix://$XDG_RUNTIME_DIR/docker.sock"
          exec ${pkgs.docker}/bin/docker compose \
            --project-directory ${dataDir} \
            -f ${composeFile} \
            down
        '';
      in
      {
        options.services.jellyfin.enable = lib.mkEnableOption
          "the Jellyfin self-hosted image drive";
        config = lib.mkIf cfg.enable { 
          systemd.user.services.jellyfin = {
            Unit = {
              Description = "Jellyfin Media Server";
              Requires = [ "docker.service" ];
              After = [ "docker.service" ];
            };

            Service = {
              Type = "oneshot";
              RemainAfterExit = true;
              Environment = [ "DOCKER_HOST=unix://%t/docker.sock" ];
              #ExecStartPre = [
              #"${pkgs.coreutils}/bin/mkdir -p ${dataDir}/library ${dataDir}/postgres ${dataDir}/redis"
              #];
              ExecStart = composeUp;
              ExecStop = composeDown;
            };

            Install.WantedBy = [ "default.target" ];
          };
        };
      };
    };
}

