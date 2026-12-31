{ ... }:
{
  imports = [
    ../../modules/selfhosted
  ];

  services.selfhost = {
    enable = false;
    uid = 996;
    gid = 996;

    docker.networks.ai.enable = false;

    immich.enable = false;
    sure.enable = false;
    grocy.enable = false;
    ollama.enable = false;
    jellyfin.enable = false;
  };

}
