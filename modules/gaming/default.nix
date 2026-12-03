{ den, ... }:
{
  den.aspects.gaming = {
    includes = [
      den.aspects.steam
    ];

    nixos =
      { ... }:
      {
        # --- Steam configuration ---
        programs.steam.dedicatedServer.openFirewall = true;

        # --- GameMode ---
        programs.gamemode.enable = true;
      };

    homeManager =
      { pkgs, ... }:
      {
        home.packages = with pkgs; [
          protonup-qt
          mangohud
          prismlauncher
        ];
      };
  };
}
