{
  inputs,
  pkgs,
  ...
}:
{
  imports = [
    inputs.nix-index-database.nixosModules.default
  ];

  programs = {
    thunar = {
      enable = true;
      plugins = with pkgs; [
        thunar-archive-plugin
        thunar-vcs-plugin
        thunar-media-tags-plugin
        thunar-volman
      ];
    };

    localsend = {
      enable = true;
      openFirewall = true;
    };

    nh = {
      enable = true;
      flake = "/home/marcos/nixos-config";
      clean = {
        enable = true;
        extraArgs = "--keep-since 4d --keep 3";
      };
    };

    niri.enable = true;
    gnupg.agent.enable = true;
    dconf.enable = true;
    nix-ld.enable = true;
    nix-index.enable = true;
    comma.enable = true;
    nix-index-database.comma.enable = true;
  };
}
