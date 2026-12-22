{
  ...
}:
{
  programs.topgrade = {
    enable = true;

    settings = {
      commands = {
        "nh clean" = "nh clean all --keep-since 4d --keep 3";
      };

      misc = {
        cleanup = true;
        disable = [
          "system"
          "nix"
          "home_manager"
        ];
      };

      firmware.upgrade = false;
    };
  };
}
