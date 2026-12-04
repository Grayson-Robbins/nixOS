{
  programs.waybar.settings.main.style = ''
    * {
      font-family: "JetBrainsMono Nerd Font";
      font-size: 13px;
      border: none;
      border-radius: 12px; /* The 'rounder' look */
    }

    window#waybar {
      background: rgba(20, 20, 20, 0.9);
      color: #ffffff;
      border-bottom: 1px solid rgba(255, 255, 255, 0.1);
    }

    #pulseaudio, #network, #clock, #tray, #control-panel {
      padding: 2px 10px;
      margin: 4px;
      background: rgba(255, 255, 255, 0.1);
      border-radius: 12px;
    }
  '';
}
