{
  ...
}:
{
  programs.keepassxc = {
    enable = true;
    settings = {
      General = {
        ConfigVersion = 2;
        MinimizeAfterUnlock = true;
      };

      Browser = {
        Enabled = true;
        Browser_AllowLocalhostWithPasskeys = true;
        SearchInAllDatabases = true;
      };

      GUI = {
        AdvancedSettings = true;
        MinimizeOnClose = true;
        MinimizeToTray = true;
        ShowTrayIcon = true;
        ApplicationTheme = "dark";
        TrayIconAppearance = "monochrome-dark";
      };

      PasswordGenerator = {
        Length = 20;
        LowerCase = true;
        SpecialChars = true;
        UpperCase = true;
      };

      Security = {
        ClearClipboardTimeout = 15;
        ClearSearch = true;
        EnableCopyOnDoubleClick = true;
        LockDatabaseIdle = true;
        LockDatabaseIdleSeconds = 1800;
        IconDownloadFallback = true;
      };

      SSHAgent = {
        Enabled = true;
      };
    };
  };
}
