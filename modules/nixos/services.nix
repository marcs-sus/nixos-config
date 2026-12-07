{
  pkgs,
  ...
}:
{
  services = {
    displayManager.noctalia-greeter = {
      enable = true;

      cursorTheme = {
        package = pkgs.bibata-cursors;
        name = "Bibata-Modern-Classic";
      };

      settings = {
        appearance.hide_logo = true;
        cursor.size = 24;
        keyboard = {
          layout = "br-abnt2";
          numlock = true;
        };
      };
    };

    logind = {
      settings.Login = {
        HandlePowerKey = "ignore";
        HandlePowerKeyLongPress = "poweroff";
      };
    };

    pipewire = {
      enable = true;
      alsa.enable = true;
      pulse.enable = true;
    };

    fwupd.enable = true;
    openssh.enable = true;
    fail2ban.enable = true;
    earlyoom.enable = true;
    flatpak.enable = true;
    gnome.gnome-keyring.enable = true;
    lact.enable = true;
    gvfs.enable = true;
    tumbler.enable = true;
    printing.enable = true;
  };
}
