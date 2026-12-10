{
  pkgs,
  inputs,
  lib,
  ...
}:
{
  imports = [
    inputs.lanzaboote.nixosModules.lanzaboote
  ];

  boot = {
    loader = {
      systemd-boot.enable = lib.mkForce false; # Lanzaboote currently replaces the systemd-boot module.
      efi.canTouchEfiVariables = true;
    };

    lanzaboote = {
      enable = true;
      pkiBundle = "/var/lib/sbctl";
    };

    kernelPackages = pkgs.linuxPackages_latest;
    initrd.luks.devices."cryptlvm".device = "/dev/disk/by-label/cryptlvm";
  };
}
