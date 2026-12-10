{
  ...
}:
{
  nix = {
    settings = {
      trusted-users = [
        "root"
        "marcos"
      ];

      experimental-features = [
        "nix-command"
        "flakes"
      ];

      auto-optimise-store = true;
    };
  };
}
