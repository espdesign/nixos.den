# abberath is a HP OMEN 25L gaming/workstation (intel, nvidia turing)
{
  inputs,
  den,
  lib,
  ...
}:
{
  den.aspects.abberath = {
    includes = [
      den.provides.hostname
      den.aspects.gnome
      den.aspects.auto-upgrade
      (den.provides.steam-console "jake")
    ];
    provides.to-users.includes = [
      den.aspects.gui-core
      den.aspects.cli
      den.aspects.pipewire-sound
      den.aspects.vm
      den.aspects.cups-print
      den.aspects.fonts
      den.aspects.virt-manager

      #specific to gaming desktop
      den.aspects.gaming
      den.aspects.emulation
      den.aspects.nvidia

    ];
    nixos =
      { pkgs, ... }:
      {
        imports = [ ../_nixos/abberath-omen.nix ];
        environment.systemPackages = with pkgs; [ ];

        fileSystems."/mnt/data" = {
          device = "/dev/disk/by-id/ata-WDC_WD10EZEX-60WN4A2_WD-WCC6Y3UFVJ0Y-part1";
          fsType = "ext4";
        };

        systemd.tmpfiles.rules = [
          "d /mnt/data/roms 0775 espdesign users -"
          "d /mnt/data/roms/n64 0775 espdesign users -"
        ];
      };
  };
}
