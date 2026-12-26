{
  pkgs,
  ...
}:
{
  programs = {
    home-manager.enable = true;
    neovim.enable = true;
    qalculate.enable = true;
    obs-studio.enable = true;
    obsidian.enable = true;
    yt-dlp.enable = true;
    prismlauncher.enable = true;

    chromium = {
      enable = true;
      package = pkgs.ungoogled-chromium;
    };
  };
}
