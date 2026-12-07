{
  ...
}:
{
  wayland.windowManager.niri = {
    enable = true;

    settings = {
      _children = [
        {
          spawn-at-startup._args = [ "noctalia" ];
        }
        {
          output = {
            _args = [ "HDMI-A-1" ];
            mode = "1920x1080";
          };
        }

        {
          window-rule = {
            _children = [
              {
                match._props = {
                  app-id = "firefox|zen$";
                  title = "^Picture-in-Picture$";
                };
              }
            ];
            open-floating = true;
          };
        }
        {
          window-rule = {
            _children = [
              { match._props.app-id = "zen|brave-origin$"; }
            ];
            open-maximized = true;
          };
        }
        {
          window-rule = {
            _children = [
              { match._props.app-id = "^org\\.keepassxc\\.KeePassXC$"; }
              { match._props.app-id = "^org\\.gnome\\.World\\.Secrets$"; }
            ];
            block-out-from = "screen-capture";
          };
        }
        {
          window-rule = {
            geometry-corner-radius._args = [
              12.0
              12.0
              12.0
              12.0
            ];
            clip-to-geometry = true;
          };
        }
        {
          window-rule = {
            _children = [
              { match._props.app-id = "dev.noctalia.Noctalia"; }
            ];
            open-floating = true;
            default-column-width.fixed = 1080;
            default-window-height.fixed = 920;
          };
        }
        {
          window-rule = {
            _children = [
              { match._props.app-id = "vesktop|ferdium$"; }
              { match._props.app-id = "^org\\.mozilla\\.Thunderbird$"; }
            ];
            default-column-width.proportion = 0.75;
          };
        }
        {
          window-rule = {
            _children = [
              {
                match._props = {
                  app-id = "steam";
                  title = "^notificationtoasts_\\d+_desktop$";
                };
              }
            ];
            default-floating-position._props = {
              x = 10;
              y = 10;
              relative-to = "bottom-right";
            };
          };
        }
        {
          window-rule = {
            _children = [
              { match._props.app-id = "^steam_app_[0-9]+$"; }
            ];
            open-fullscreen = true;
          };
        }

        {
          layer-rule = {
            match._props.namespace = "^noctalia-(bar-[^\"]+|notification|dock|panel|attached-panel|osd)$";
          };
        }
        {
          layer-rule = {
            match._props.namespace = "noctalia-window-switcher";
          };
        }
      ];

      input = {
        keyboard.xkb = {
          layout = "br";
          model = "abnt2";
        };

        disable-power-key-handling = { };

        focus-follows-mouse._props.max-scroll-amount = "0%";
      };

      layout = {
        gaps = 14;
        center-focused-column = "never";

        preset-column-widths._children = [
          { proportion = 0.33333; }
          { proportion = 0.5; }
          { proportion = 0.66667; }
        ];

        default-column-width.proportion = 0.5;

        focus-ring = {
          width = 2;
          active-color = "#7aa2f7";
          inactive-color = "#565f89";
        };

        border = {
          on = { };
          width = 2;
          active-color = "#bb9af7";
          inactive-color = "#414868";
          urgent-color = "#f7768e";
        };

        shadow = {
          on = { };
          softness = 30;
          spread = 5;
          offset._props = {
            x = 0;
            y = 5;
          };
          color = "#0007";
        };
      };

      cursor = {
        xcursor-theme = "Bibata-Modern-Classic";
        xcursor-size = 24;
      };

      hotkey-overlay.skip-at-startup = { };
      prefer-no-csd = { };
      screenshot-path = "~/Pictures/Screenshots/Screenshot from %Y-%m-%d %H-%M-%S.png";

      binds = {
        "Mod+Shift+Slash".show-hotkey-overlay = { };

        "Mod+Space".spawn-sh._args = [ "noctalia msg panel-toggle launcher" ];
        "Mod+V".spawn-sh._args = [ "noctalia msg panel-toggle clipboard" ];
        "Mod+S".spawn-sh._args = [ "noctalia msg panel-toggle control-center" ];
        "Mod+Alt+L".spawn-sh._args = [ "noctalia msg session lock" ];
        "Mod+Shift+A".spawn-sh._args = [
          "noctalia msg plugin blackbartblues/audio-switcher:service all cycle-output"
        ];
        "Mod+Semicolon".spawn-sh._args = [ "noctalia msg settings-toggle" ];
        "Mod+Tab".spawn-sh._args = [ "noctalia msg window-switcher" ];
        "Mod+Shift+Tab".spawn-sh._args = [ "noctalia msg window-switcher hold reverse" ];

        "Mod+T" = {
          _props.hotkey-overlay-title = "Open a Terminal: kitty";
          spawn._args = [ "kitty" ];
        };

        "Mod+E" = {
          _props.hotkey-overlay-title = "Open a File Manager: thunar";
          spawn._args = [ "thunar" ];
        };

        "XF86AudioRaiseVolume".spawn-sh._args = [ "noctalia msg volume-up" ];
        "XF86AudioLowerVolume".spawn-sh._args = [ "noctalia msg volume-down" ];
        "XF86AudioMute".spawn-sh._args = [ "noctalia msg volume-mute" ];

        "XF86AudioPlay" = {
          _props.allow-when-locked = true;
          spawn-sh._args = [ "playerctl play-pause" ];
        };
        "XF86AudioStop" = {
          _props.allow-when-locked = true;
          spawn-sh._args = [ "playerctl stop" ];
        };
        "XF86AudioPrev" = {
          _props.allow-when-locked = true;
          spawn-sh._args = [ "playerctl previous" ];
        };
        "XF86AudioNext" = {
          _props.allow-when-locked = true;
          spawn-sh._args = [ "playerctl next" ];
        };

        "XF86MonBrightnessUp".spawn-sh._args = [ "noctalia msg brightness-up" ];
        "XF86MonBrightnessDown".spawn-sh._args = [ "noctalia msg brightness-down" ];
        "XF86Calculator".spawn._args = [ "qalculate-gtk" ];
        "XF86PowerOff".spawn-sh._args = [ "noctalia msg panel-toggle session" ];

        "Mod+O" = {
          _props.repeat = false;
          toggle-overview = { };
        };
        "Mod+Q" = {
          _props.repeat = false;
          close-window = { };
        };

        "Mod+Left".focus-column-left = { };
        "Mod+Down".focus-window-down = { };
        "Mod+Up".focus-window-up = { };
        "Mod+Right".focus-column-right = { };
        "Mod+H".focus-column-left = { };
        "Mod+J".focus-window-down = { };
        "Mod+K".focus-window-up = { };
        "Mod+L".focus-column-right = { };

        "Mod+Ctrl+Left".move-column-left = { };
        "Mod+Ctrl+Down".move-window-down = { };
        "Mod+Ctrl+Up".move-window-up = { };
        "Mod+Ctrl+Right".move-column-right = { };
        "Mod+Ctrl+H".move-column-left = { };
        "Mod+Ctrl+J".move-window-down = { };
        "Mod+Ctrl+K".move-window-up = { };
        "Mod+Ctrl+L".move-column-right = { };

        "Mod+Home".focus-column-first = { };
        "Mod+End".focus-column-last = { };
        "Mod+Ctrl+Home".move-column-to-first = { };
        "Mod+Ctrl+End".move-column-to-last = { };

        "Mod+Shift+Left".focus-monitor-left = { };
        "Mod+Shift+Down".focus-monitor-down = { };
        "Mod+Shift+Up".focus-monitor-up = { };
        "Mod+Shift+Right".focus-monitor-right = { };
        "Mod+Shift+H".focus-monitor-left = { };
        "Mod+Shift+J".focus-monitor-down = { };
        "Mod+Shift+K".focus-monitor-up = { };
        "Mod+Shift+L".focus-monitor-right = { };

        "Mod+Shift+Ctrl+Left".move-column-to-monitor-left = { };
        "Mod+Shift+Ctrl+Down".move-column-to-monitor-down = { };
        "Mod+Shift+Ctrl+Up".move-column-to-monitor-up = { };
        "Mod+Shift+Ctrl+Right".move-column-to-monitor-right = { };
        "Mod+Shift+Ctrl+H".move-column-to-monitor-left = { };
        "Mod+Shift+Ctrl+J".move-column-to-monitor-down = { };
        "Mod+Shift+Ctrl+K".move-column-to-monitor-up = { };
        "Mod+Shift+Ctrl+L".move-column-to-monitor-right = { };

        "Mod+Page_Down".focus-workspace-down = { };
        "Mod+Page_Up".focus-workspace-up = { };
        "Mod+U".focus-workspace-down = { };
        "Mod+I".focus-workspace-up = { };

        "Mod+Ctrl+Page_Down".move-column-to-workspace-down = { };
        "Mod+Ctrl+Page_Up".move-column-to-workspace-up = { };
        "Mod+Ctrl+U".move-column-to-workspace-down = { };
        "Mod+Ctrl+I".move-column-to-workspace-up = { };

        "Mod+Shift+Page_Down".move-workspace-down = { };
        "Mod+Shift+Page_Up".move-workspace-up = { };
        "Mod+Shift+U".move-workspace-down = { };
        "Mod+Shift+I".move-workspace-up = { };

        "Mod+WheelScrollDown" = {
          _props.cooldown-ms = 150;
          focus-workspace-down = { };
        };
        "Mod+WheelScrollUp" = {
          _props.cooldown-ms = 150;
          focus-workspace-up = { };
        };
        "Mod+Ctrl+WheelScrollDown" = {
          _props.cooldown-ms = 150;
          move-column-to-workspace-down = { };
        };
        "Mod+Ctrl+WheelScrollUp" = {
          _props.cooldown-ms = 150;
          move-column-to-workspace-up = { };
        };

        "Mod+WheelScrollRight".focus-column-right = { };
        "Mod+WheelScrollLeft".focus-column-left = { };
        "Mod+Ctrl+WheelScrollRight".move-column-right = { };
        "Mod+Ctrl+WheelScrollLeft".move-column-left = { };

        "Mod+Shift+WheelScrollDown".focus-column-right = { };
        "Mod+Shift+WheelScrollUp".focus-column-left = { };
        "Mod+Ctrl+Shift+WheelScrollDown".move-column-right = { };
        "Mod+Ctrl+Shift+WheelScrollUp".move-column-left = { };

        "Mod+1".focus-workspace = 1;
        "Mod+2".focus-workspace = 2;
        "Mod+3".focus-workspace = 3;
        "Mod+4".focus-workspace = 4;
        "Mod+5".focus-workspace = 5;
        "Mod+6".focus-workspace = 6;
        "Mod+7".focus-workspace = 7;
        "Mod+8".focus-workspace = 8;
        "Mod+9".focus-workspace = 9;

        "Mod+Ctrl+1".move-column-to-workspace = 1;
        "Mod+Ctrl+2".move-column-to-workspace = 2;
        "Mod+Ctrl+3".move-column-to-workspace = 3;
        "Mod+Ctrl+4".move-column-to-workspace = 4;
        "Mod+Ctrl+5".move-column-to-workspace = 5;
        "Mod+Ctrl+6".move-column-to-workspace = 6;
        "Mod+Ctrl+7".move-column-to-workspace = 7;
        "Mod+Ctrl+8".move-column-to-workspace = 8;
        "Mod+Ctrl+9".move-column-to-workspace = 9;

        "Mod+BracketLeft".consume-or-expel-window-left = { };
        "Mod+BracketRight".consume-or-expel-window-right = { };
        "Mod+Comma".consume-window-into-column = { };
        "Mod+Period".expel-window-from-column = { };

        "Mod+R".switch-preset-column-width = { };
        "Mod+Shift+R".switch-preset-window-height = { };
        "Mod+Ctrl+R".reset-window-height = { };
        "Mod+F".maximize-column = { };
        "Mod+Shift+F".fullscreen-window = { };
        "Mod+Ctrl+F".expand-column-to-available-width = { };

        "Mod+C".center-column = { };
        "Mod+Ctrl+C".center-visible-columns = { };

        "Mod+Minus".set-column-width = "-10%";
        "Mod+Equal".set-column-width = "+10%";
        "Mod+Shift+Minus".set-window-height = "-10%";
        "Mod+Shift+Equal".set-window-height = "+10%";

        "Mod+Z".toggle-window-floating = { };
        "Mod+Shift+Z".switch-focus-between-floating-and-tiling = { };
        "Mod+W".toggle-column-tabbed-display = { };

        "Print".screenshot = { };
        "Ctrl+Print".screenshot-screen._props.show-pointer = false;
        "Alt+Print".screenshot-window = { };

        "Mod+Escape" = {
          _props.allow-inhibiting = false;
          toggle-keyboard-shortcuts-inhibit = { };
        };

        "Ctrl+Alt+Delete".quit = { };
        "Mod+Shift+P".power-off-monitors = { };
      };

      debug.honor-xdg-activation-with-invalid-serial = { };
    };
  };
}
