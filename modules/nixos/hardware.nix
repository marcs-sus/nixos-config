{
  inputs,
  ...
}:
{
  imports = [
    inputs.nixos-hardware.nixosModules.gigabyte-b550
  ];

  hardware = {
    cpu.amd.updateMicrocode = true;
    xone.enable = true;

    amdgpu = {
      overdrive.enable = true;
      initrd.enable = true;
    };

    graphics = {
      enable = true;
      enable32Bit = true;
    };

    bluetooth = {
      enable = true;
      powerOnBoot = true;
      settings = {
        General = {
          Experimental = true;
          FastConnectable = true;
        };
        Policy = {
          AutoEnable = true;
        };
      };
    };
  };

  fileSystems."/mnt/storage" = {
    device = "/dev/disk/by-label/storage";
    fsType = "ext4";
  };
}
