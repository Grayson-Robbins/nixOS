# Edit this configuration file to define what should be installed on
# your system. Help is available in the configuration.nix(5) man page, on
# https://search.nixos.org/options and in the NixOS manual (`nixos-help`).

{ pkgs, ... }:

{
  imports =
    [ 
      ./hardware-configuration.nix # DO NOT TOUCH AND DO NOT EDIT THE FILE ITSELF

      # Desktop-specific self-hosted configuration
      ./selfhost.nix

      # Manage host-specific network/misc settings related to access and selfhosted capabilities
      ./infrastructure.nix

      # Shared system modules
      ../../modules/nixos/nh.nix
      ../../modules/nixos/wifi.nix

      # Provides custom options for configuring gaming
      ../../modules/gaming/gaming.nix
      ../../modules/services/searxng.nix

      # Handles system-wide styling
      #../../modules/nixos/stylix.nix
    ];


  # Use the systemd-boot EFI boot loader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # DRIVERS - NEEDED for AMD GPUs 
  boot.initrd.kernelModules = [ "amdgpu" ];

  # networking.hostName = "nixos"; # Define your hostname.
  # Pick only one of the below networking options.
  # networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.
  # networking.networkmanager.enable = true;  # Easiest to use and most distros use this by default.

  # Set your time zone.
   time.timeZone = "America/Chicago";

  # Configure network proxy if necessary
  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

  # Select internationalisation properties.
  # i18n.defaultLocale = "en_US.UTF-8";
  # console = {
  #   font = "Lat2-Terminus16";
  #   keyMap = "us";
  #   useXkbConfig = true; # use xkb.options in tty.
  # };

  # Enable the GNOME Desktop Environment.
  services.displayManager.gdm.enable = true;
  
  # Enable Hyprland
  #services.displayManager.gdm.wayland = true;
  services.xserver.videoDrivers = [ "amdgpu" ]; # Set video drivers for gaming, also enables them for wayland
 
  environment.sessionVariables = {
    #WLR_NO_HARDWARE_CURSORS = "1"; # If cursor becomes invisible in wayland
    QT_QPA_PLATFORMTHEME="qt5ct"; # I think this fixes something with Discord? Unsure, been here a long time
    NIXOS_OZONE_WL = "1"; # Hint electron apps like Discord to use wayland

    #STEAM_EXTRA_COMPAT_TOOLS_PATHS = 
    #"/home/archnommer/.steam/root/compatibilitytools.d";
  };

  # Configure graphics support
  hardware.graphics = {
    enable = true; 
    enable32Bit = true;
    extraPackages = with pkgs; [ 
      rocmPackages.clr.icd 
    ];
  };

  # Configure keymap in X11
   services.xserver.xkb = {
     layout = "us";
     variant = "";
   };


  services.xserver.xkb.options = "eurosign:e,caps:escape";

  # Enable CUPS to print documents.
  services.printing.enable = true;

  # Not sure what this is but it came with initial install so I wouldn't touch it tbh
  security.rtkit.enable = true;

  # Enable sound.
  # hardware.pulseaudio.enable = true;
  # OR
  services.pipewire = {
    enable = true;
    pulse.enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
  };


  # Enable touchpad support (enabled default in most desktopManager).
  # services.libinput.enable = true;

  # Define a user account. Don't forget to set a password with ‘passwd’.
   users.users = {
    archnommer = {
     isNormalUser = true;
     home = "/home/archnommer";
     createHome = true;
     description = "Diddy Chips";
     extraGroups = [ 
        "networkmanager" 
        "wheel" # Enable ‘sudo’ for the user. 
        "adbusers" # Enable ADB operations for this user (ALVR-related)
        "input" # Provide access to inputs for Waybar
    ]; 
     packages = with pkgs; [
       # thunderbird
     ];
    };
   };


  wifi = {
    enable = true;
    secretsDirPath = "/home/archnommer/nixOS/secrets";
    ssid = "Sitcom House";
  };


  # Custom centralized config options for configuring gaming
  gaming = {
    enable = true;
    vr.enable = false;
    vintagestory.enable = false;

    # Option to enable dedicated server
    vintagestory-server.enable = false; 
  };

  # Should handle styling system-wide automaticslly
  #my-stylix = {
  #  enable = true;
  #  theme = "gruvbox-dark-medium";
  #};
  


  # Enable unfree packages
  nixpkgs.config.allowUnfree = true;

  boot = {
    kernelModules = [
      "amdgpu" # DRIVERS - NEEDED for AMD GPUs 
      "tun"
      "nft_chain_nat"
    ];
  };

  # Enable Flakes and related nix commands
  nix.settings.experimental-features = [ 
    "nix-command" 
    "flakes" 
  ];

  # List packages installed in system profile. To search, run:
  # $ nix search wget
  environment.systemPackages = with pkgs; [
    # --- IMPORTANT SYSTEM TOOLS/PACKAGES - ONLY EDIT AFTER CAREFUL RESEARCH ---
    vim # Do not forget to add an editor to edit configuration.nix! The Nano editor is also installed by default.
    wget # Used for networking, tool for getting data from websites, like sending HTTP/HTTPS/FTP requests
    git
    home-manager
    clinfo # To verify that OpenCL is correctly setup
    ethtool
    jq # Terminal tool Used for manipulating JSON data, good for troubleshooting
    ripgrep # Terminal tool for more advanced grep (text search in file) operations, good for troubleshooting
    fastfetch # Terminal tool for getting system specs in neat little readout

    # --- NON-CRITICAL ---

    mako # pure wayland notification daemon
    libnotify # mako relies on this
    kitty # terminal app (uses bash)

    awww # Wallpaper manager
    networkmanagerapplet # Provides network info for Waybar
    wofi # app launcher, based on GTK

    # For running X-compositor apps like Steam in Wayland environments like Niri
    xwayland-satellite # NEEDED IF USING WAYLAND-BASED COMPOSITOR

    # --- PROBABLY UNNECESSARY FOR ARCHNOMMER ---
    #bun # Used to make AGS projects in TS

    #proton-pass # Proton-branded Password manager
    #ladybird # Open-source Web Browsee
    #bottles # Can be used to run Windows apps,, I don't think I currently use it though


    # Used for PURELY self-hosted LLMs
    # NEEDED IF USING AI-RELATED FUNCTIONALITY IN ANY SELF-HOSTED APPS
    #(aichat.overrideAttrs (old: {
    #  nativeBuildInputs = 
    #    (old.nativeBuildInputs or [])
    #    ++ [ pkg-config ];
    #  buildInputs = 
    #    (old.buildInputs or [])
    #    ++ [ oniguruma ];
    #}))

  ];

  environment.variables.EDITOR = "nvim"; # Set neovim as the default editor for the system
  environment.shellAliases = {
    vi = "nix run ~/nixOS/"; # Use custom nvim config flake rather than nvim package

    # Use in place of "docker" when running docker commands for the selfhost user
    selfhost-docker = "sudo -u selfhost env XDG_RUNTIME_DIR=/run/user/996 DOCKER_HOST=unix:///run/user/996/docker.sock docker";
  };

  xdg.portal.enable = true; # Enable desktop portal

  # Enable Niri, the Wayland-based Tiling Windoe Manager that uses columns for organizing window tiles
  programs.niri.enable = true;

  # Set extension for home-manager backup files, so that backup files will be something like <filename>.backup
  home-manager.backupFileExtension = "backup";


  # Copy the NixOS configuration file and link it from the resulting system
  # (/run/current-system/configuration.nix). This is useful in case you
  # accidentally delete configuration.nix.
  # system.copySystemConfiguration = true;

  # This option defines the first version of NixOS you have installed on this particular machine,
  # and is used to maintain compatibility with application data (e.g. databases) created on older NixOS versions.
  #
  # Most users should NEVER change this value after the initial install, for any reason,
  # even if you've upgraded your system to a new NixOS release.
  #
  # This value does NOT affect the Nixpkgs version your packages and OS are pulled from,
  # so changing it will NOT upgrade your system - see https://nixos.org/manual/nixos/stable/#sec-upgrading for how
  # to actually do that.
  #
  # This value being lower than the current NixOS release does NOT mean your system is
  # out of date, out of support, or vulnerable.
  #
  # Do NOT change this value unless you have manually inspected all the changes it would make to your configuration,
  # and migrated your data accordingly.
  #
  # For more information, see `man configuration.nix` or https://nixos.org/manual/nixos/stable/options#opt-system.stateVersion .
  system.stateVersion = "24.11"; # Did you read the comment?

}

