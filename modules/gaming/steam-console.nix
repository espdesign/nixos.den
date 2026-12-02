{ den, ... }:
{
  den.provides.steam-console = userName: {
    nixos = {
      services.displayManager.autoLogin = {
        enable = true;
        user = userName;
      };

      # Workaround for GNOME/GDM autologin race with getty on tty1
      # https://github.com/NixOS/nixpkgs/issues/103746
      systemd.services."getty@tty1".enable = false;
      systemd.services."autovt@tty1".enable = false;
    };

    provides.${userName}.homeManager =
      { lib, pkgs, ... }:
      {
        home.packages = [ pkgs.gnomeExtensions.no-overview ];

        xdg.configFile."autostart/steam-bigpicture.desktop".text = ''
          [Desktop Entry]
          Type=Application
          Name=Steam Big Picture
          Comment=Start Steam in fullscreen Big Picture mode
          Exec=steam -bigpicture
          Icon=steam
          Terminal=false
          Categories=Game;
          X-GNOME-Autostart-enabled=true
        '';

        # Couch/TV-friendly GNOME power, lock, and startup overview settings
        dconf = {
          enable = true;
          settings = {
            "org/gnome/shell" = {
              disable-user-extensions = false;
              enabled-extensions = [ "no-overview@fthx" ];
            };
            "org/gnome/desktop/session" = {
              idle-delay = lib.hm.gvariant.mkUint32 0;
            };
            "org/gnome/desktop/screensaver" = {
              lock-enabled = false;
              idle-activation-enabled = false;
            };
            "org/gnome/settings-daemon/plugins/power" = {
              sleep-inactive-ac-type = "nothing";
            };
          };
        };
      };
  };
}
