{
  pkgs,
  ...
}:
{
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

    steam = {
      enable = true;
      remotePlay.openFirewall = true;
      dedicatedServer.openFirewall = true;
      extraCompatPackages = with pkgs; [
        proton-ge-bin
      ];

    };

    gamemode = {
      enable = true;
      settings = {
        general = {
          renice = 10;
        };

        gpu = {
          apply_gpu_optimisations = "accept-responsibility";
          gpu_device = 1;
          amd_performance_level = "high";
        };
      };
    };

    localsend = {
      enable = true;
      openFirewall = true;
    };

    niri.enable = true;
    gnupg.agent.enable = true;
    dconf.enable = true;
    nix-ld.enable = true;
    nh.enable = true;
    nix-index.enable = true;
    comma.enable = true;
  };
}
