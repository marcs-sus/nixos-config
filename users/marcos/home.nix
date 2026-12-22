{
  ...
}:
{
  imports = [
    ../../modules/default.nix
  ];

  home = {
    username = "marcos";
    homeDirectory = "/home/marcos";
  };

  home.stateVersion = "26.05";
}
