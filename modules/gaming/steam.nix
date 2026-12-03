{ den, ... }:
{
  den.aspects.steam = {
    includes = [
      (den.provides.unfree [
        "steam"
        "steam-unwrapped"
      ])
    ];

    nixos =
      { ... }:
      {
        programs.steam = {
          enable = true;
          remotePlay.openFirewall = true;
          localNetworkGameTransfers.openFirewall = true;
        };
      };
  };
}
