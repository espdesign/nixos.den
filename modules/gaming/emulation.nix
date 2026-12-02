{ den, ... }:
{
  den.aspects.emulation = {
    homeManager =
      { pkgs, ... }:
      {
        home.packages = with pkgs; [
          (retroarch.withCores (
            cores: with cores; [
              mupen64plus
              parallel-n64
            ]
          ))
          steam-rom-manager
        ];
      };
  };
}
