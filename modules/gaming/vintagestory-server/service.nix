{ user, group, dataDir, startScript, ... }:

{
# --- Systemd Service ---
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
}
