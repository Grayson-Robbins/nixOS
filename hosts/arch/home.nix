{ pkgs, ... }:
{
  home.username = "archnommer"; 
  home.homeDirectory = "/home/archnommer"; 

  imports = [
    ../../modules/home-manager/desktop/styling/waybar
    ../../homeModules/packages.nix
    ../../homeModules/yazi.nix
    ../../homeModules/qutebrowser.nix
    ../../homeModules/applications/discord.nix
    ../../homeModules/applications/mpv.nix
    ../../homeModules/applications/odysseus
    ../../homeModules/terminal.nix

    ../../modules/home-manager/applications/aichat

    ../../modules/home-manager/desktop
    ../../modules/home-manager/tools/wayvnc.nix
  ];

  # Enable terminal app
  programs.kitty.enable = true;

  home.packages = with pkgs; [
    xwayland # NEEDED FOR WAYLAND COMPOSITORS 
    prismlauncher # Open-source minecraft launcher
    mullvad-browser # Privacy-focused web browser
    # Exclude Tailscale until more comfortable
    tailscale # LEAVE ENABLED WHILE TROUBLESHOOTING SO I DONT LOSE ACCESS TO REMOTE!

    freetube # FOSS, privacy-focused YouTube client
    discord
  ];


  # DON'T DIRECTLY EDIT BELOW
  home.stateVersion = "24.05"; # Ensure compatibility
  programs.home-manager.enable = true;
}

