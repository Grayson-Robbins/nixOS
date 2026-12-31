{ pkgs, ... }:
let
  tailscaleIP = "100.126.31.43";
in
{
  home.packages = with pkgs; [
    # Enable WayVNC for remote connection
    wayvnc
  ];

  xdg.portal = {
    enable = true;
    extraPortals = with pkgs; [ xdg-desktop-portal-wlr ];
    config.common.default = "*";
  };

  services.wayvnc = {
    enable = true;
    autoStart = true;
    settings = {
      address = tailscaleIP;
      port = 5900;
    };
  };

  home.sessionVariables = {
    WLR_BACKENDS = "headless";
    WLR_LIBINPUT_NO_DEVICES = 1;
  };

  home.shellAliases = {
    headless-vnc = "niri & && export WAYLAND_DISPLAY='wayland-2' && wayvnc";
  };
}
