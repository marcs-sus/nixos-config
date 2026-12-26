{
  ...
}:
{
  programs = {
    git = {
      enable = true;
      includes = [ { path = "~/.config/git/credentials"; } ];

      settings = {
        init.defaultBranch = "main";
      };
    };

    gh = {
      enable = true;
      gitCredentialHelper.enable = true;
    };
  };
}
