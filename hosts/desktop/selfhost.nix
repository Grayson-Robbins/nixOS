{ ... }:
{
  imports = [
    ../../modules/selfhosted
  ];

  services.selfhost = {
    enable = true;
    uid = 996;
    gid = 996;

    docker.networks.ai.enable = true;

    immich.enable = true;
    sure.enable = true;
    grocy.enable = true;
    ollama.enable = true;
    jellyfin.enable = true;
  };

}
