{
  ...
}:
{
  imports = [
    ./hardware-configuration.nix
    ../../modules/default.nix
  ];

  i18n.defaultLocale = "en_US.UTF-8";
  console = {
    font = "Lat2-Terminus16";
    keyMap = "br-abnt2";
  };

  zramSwap.enable = true;

  nixpkgs = {
    config.allowUnfree = true;
  };

  time.timeZone = "America/Sao_Paulo";

  system.stateVersion = "26.05";
}
