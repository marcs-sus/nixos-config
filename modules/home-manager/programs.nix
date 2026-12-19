{
  inputs,
  lib,
  pkgs,
  ...
}:
{
  imports = [
    inputs.omp.homeManagerModules.default
  ];

  programs = {
    kitty = {
      enable = true;
      enableGitIntegration = true;
      themeFile = "tokyo_night_moon";
      font.name = "MesloLGM Nerd Font Mono";

      settings = {
        confirm_os_window_close = 0;
        dynamic_background_opacity = true;
        background_blur = 5;
        window_padding_width = 10;
        background_opacity = lib.mkForce "0.8";
        enable_audio_bell = false;
        mouse_hide_wait = "-1.0";
        cursor_trail = 1;
      };
    };

    keepassxc = {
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

    retroarch = {
      enable = true;
      cores = {
        mesen.enable = true;
        snes9x.enable = true;
        mgba.enable = true;
        mupen64plus.enable = true;
        melonds.enable = true;
        dolphin.enable = true;
        genesis-plus-gx.enable = true;
        fbneo.enable = true;
      };

      settings = {
        video_driver = "vulkan";
        menu_driver = "xmb";
        menu_show_core_updater = "false";
        menu_show_online_updater = "true";
        video_fullscreen = "true";
      };
    };

    chromium = {
      enable = true;
      package = pkgs.ungoogled-chromium;
    };

    gh = {
      enable = true;
      gitCredentialHelper.enable = true;
    };

    topgrade = {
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

    omp = {
      enable = true;

      settings = {
        startup.quiet = true;
      };
    };

    neovim.enable = true;
    qalculate.enable = true;
    obs-studio.enable = true;
    obsidian.enable = true;
    yt-dlp.enable = true;
    prismlauncher.enable = true;
  };
}
