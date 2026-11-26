# kitava is my standard-desktop with nvidia 3070ti
{
  inputs,
  den,
  lib,
  ...
}:
{
  den.aspects.kitava = {
    includes = [
      den.provides.hostname
      den.aspects.gnome

    ];
    provides.to-users.includes = [
      den.aspects.syncthing
      den.aspects.gui-core
      den.aspects.cli
      den.aspects.docker
      den.aspects.dev
      den.aspects.pipewire-sound
      den.aspects.vm
      den.aspects.cups-print
      den.aspects.fonts
      den.aspects.virt-manager
      den.aspects.rustdesk

      #specific to gaming desktop
      den.aspects.gaming
      den.aspects.pob
      den.aspects.nvidia

    ];
    nixos =
      { pkgs, ... }:
      {
        imports = [ ../_nixos/kitava-desktop.nix ];
        environment.systemPackages = with pkgs; [ ];

        # Xbox-to-Linux / Proton unified memory & Win32 sync support:
        # 1. 16 GiB zstd zram swap safety net (kitava has 0B disk swap with 32 GiB RAM)
        zramSwap = {
          enable = true;
          memoryPercent = 50;
          algorithm = "zstd";
        };

        # 2. Native Linux 6.14+ /dev/ntsync driver for zero-overhead Proton synchronization
        boot.kernelModules = [ "ntsync" ];
      };
  };
}
