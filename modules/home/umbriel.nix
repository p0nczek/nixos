{ ... }:
{
  # Custom XKB layout used by input.keyboard.layout below.
  home.file.".config/xkb/rules/evdev".source = ../../xkb/evdev;
  home.file.".config/xkb/symbols/plde".source = ../../xkb/plde;

  programs.umbriel = {
    enable = true;

    settings = {
      general = {
        # Ctrl is from your example for a nested/test session.
        # For a normal native session, change this to "Super".
        mod_key = "Ctrl";
        show_cheatsheet = false;

        autostart = [
          "noctalia-shell"
          "Telegram -startintray"
          "systemctl --user restart xdg-desktop-portal.service"
          "/etc/nixos/scripts/mount-hdd"
        ];
      };

      environment = {
        ELECTRON_OZONE_PLATFORM_HINT = "auto";
        QT_QPA_PLATFORM = "wayland";
        QT_WAYLAND_DISABLE_WINDOWDECORATION = "1";
        QT_QPA_PLATFORMTHEME = "gtk3";
        MOZ_ENABLE_WAYLAND = "1";
        XKB_CONFIG_EXTRA_PATH = "/home/shin/.config/xkb";
        # Umbriel owns XDG_CURRENT_DESKTOP, XDG_SESSION_TYPE,
        # DISPLAY and WAYLAND_DISPLAY. Do not set those here.
      };

      input = {
        keyboard = {
          layout = "plde";
          options = "grp:caps_toggle";
          numlock_toggle = true;
        };
        focus = {
          follows_mouse = "sloppy";
          follows_mouse_max_scroll = 0.0;
        };
      };

      output = {
        "DP-2" = {
          mode = "1920x1080@143.980";
          scale = 1.0;
          transform = "90";
          position = [ 0 0 ];
          layout.scrolling.default_extent_fraction = 1.0;
        };
        "DP-1" = {
          mode = "2560x1440@144.000";
          scale = 1.0;
          transform = "180";
          position = [ 1080 0 ];
        };
        "HDMI-A-2" = {
          mode = "2560x1440@59.951";
          scale = 1.3;
          position = [ 0 1080 ];
        };
      };

      layout = {
        gap = 16;
        extent_presets = [ 1.0 0.6666 0.3333 ];
        scrolling = {
          center_focused = "never";
          default_extent_fraction = 0.3333;
        };
      };

      window_rule = [
        {
          match.is_focused = false;
          opacity = 0.85;
        }
        {
          match.is_focused = true;
          opacity = 0.95;
        }
        {
          match.app_id = "^niri-bg-box$";
          border_width = 0;
          outer_border_width = 0;
          corner_radius = 0;
          shadow = false;
        }
        {
          match.app_id = "^filmik-tlo$";
          default_floating = true;
          border_width = 0;
          outer_border_width = 0;
          corner_radius = 0;
          shadow = false;
        }
        {
          match.app_id = "^zen$";
          match.title = "^YouTube$";
          opacity = 1.0;
        }
        {
          match.app_id = "^org\\.telegram\\.desktop$";
          default_floating = true;
          default_floating_size_px = {
            width = 700;
            height = 1000;
          };
        }
      ];

      appearance = {
        prefer_no_csd = true;
        corner_radius = 20;
      };

      colors = {
        shadow = "#120f1870";
        insert_hint = "#c7a1d880";
        border = {
          focused = "#c7a1d8";
          unfocused = "#1c1822";
          outer = "#1c1822";
        };
        tab_bar = {
          background = "#1c1822";
          text = "#1c1822";
          active = "#c7a1d8";
          active_text = "#1c1822";
          active_unfocused = "#792b9b";
          active_unfocused_text = "#c7a1d8";
          urgent = "#e9899d";
          urgent_text = "#1c1822";
        };
        overview.badge = "#c7a1d8";
        warning = "#e9899d";
        error = "#e9899d";
      };

      animation = {
        enabled = true;
        windows_in = {
          enabled = true;
          duration_ms = 200;
          curve = "easeout";
          style = "fade";
        };
        windows_out = {
          enabled = true;
          duration_ms = 200;
          curve = "easeout";
          style = "fade";
        };
        windows_move = {
          enabled = true;
          curve = "spring:1,800";
        };
        windows_resize = {
          enabled = true;
          curve = "spring:1,1000";
        };
        windows_opacity = {
          enabled = true;
          curve = "spring:1,900";
        };
        workspaces = {
          enabled = true;
          style = "slide";
          curve = "spring:1,1000";
        };
        overview = {
          enabled = true;
          curve = "spring:1,900";
          workspace_curve = "spring:1,900";
        };
        border = {
          enabled = true;
          curve = "spring:1,900";
        };
      };

      keybinds = {
        "Alt+Y" = {
          action = "spawn /etc/profiles/per-user/shin/bin/zen --new-window https://music.youtube.com/";
          repeat = false;
        };
        "Alt+K" = {
          action = "spawn /etc/profiles/per-user/shin/bin/zen --new-window https://www.kimi.com/?chat_enter_method=new_chat";
          repeat = false;
        };
        "Alt+C" = {
          action = "spawn /etc/profiles/per-user/shin/bin/zen --new-window https://claude.ai/new";
          repeat = false;
        };
        "Alt+Z" = {
          action = "spawn appimage-run /home/shin/Downloads/ZenNotes-*-linux-x86_64.AppImage";
          repeat = false;
        };
        "Alt+F" = {
          action = "spawn zen";
          repeat = false;
        };
        "Mod+Backspace" = {
          action = "spawn nautilus";
          repeat = false;
        };
        "Alt+E" = {
          action = "spawn /etc/nixos/scripts/toggle-app discord discord";
          repeat = false;
        };
        "Alt+N" = {
          action = "spawn /etc/nixos/scripts/toggle-app org.telegram.desktop Telegram";
          repeat = false;
        };
        "Ctrl+Tab" = {
          action = "spawn kitty";
          repeat = false;
        };
        "Mod+O" = {
          action = "spawn vicinae toggle";
          repeat = false;
        };
        "Ctrl+Q" = {
          action = "window-close";
          repeat = false;
        };

        # These monitor helpers are retained from Niri.
        # Check whether they call Niri IPC before using them with Umbriel.
        "Alt+F3" = {
          action = "spawn /etc/nixos/scripts/monitor1-toggle";
          repeat = false;
        };
        "Alt+F2" = {
          action = "spawn /etc/nixos/scripts/monitor2-toggle";
          repeat = false;
        };
        "Alt+F1" = {
          action = "spawn /etc/nixos/scripts/tv-on";
          repeat = false;
        };
        "Alt+Q" = {
          action = "spawn /etc/nixos/scripts/tv-toggle";
          repeat = false;
        };

        "XF86AudioRaiseVolume" = {
          action = "spawn /etc/nixos/scripts/niri-app-volume.sh +5";
          allow_when_locked = true;
        };
        "XF86AudioLowerVolume" = {
          action = "spawn /etc/nixos/scripts/niri-app-volume.sh -5";
          allow_when_locked = true;
        };
        "F3" = {
          action = "spawn noctalia-shell ipc call brightness decrease";
          allow_when_locked = true;
        };
        "F2" = {
          action = "spawn noctalia-shell ipc call brightness increase";
          allow_when_locked = true;
        };
        "F1" = {
          action = "spawn noctalia-shell ipc call volume muteInput";
          allow_when_locked = true;
        };
        "XF86AudioNext" = {
          action = "spawn noctalia-shell ipc call media next";
          allow_when_locked = true;
        };
        "XF86AudioPrev" = {
          action = "spawn noctalia-shell ipc call media previous";
          allow_when_locked = true;
        };
        "XF86AudioPlay" = {
          action = "spawn noctalia-shell ipc call media playPause";
          allow_when_locked = true;
        };
        "XF86AudioPause" = {
          action = "spawn noctalia-shell ipc call media playPause";
          allow_when_locked = true;
        };

        "Mod+WheelDown" = {
          action = "workspace-next";
          cooldown_ms = 150;
        };
        "Mod+WheelUp" = {
          action = "workspace-previous";
          cooldown_ms = 150;
        };
        "Mod+WheelRight" = "window-focus-right";
        "Mod+WheelLeft" = "window-focus-left";
        "Mod+I" = "workspace-next";
        "Mod+E" = "workspace-previous";

        # Kept as-is; these helpers may still call Niri IPC internally.
        "Mod+N" = "spawn /etc/nixos/scripts/focus-nav right";
        "Mod+A" = "spawn /etc/nixos/scripts/focus-nav left";

        "Mod+F" = "window-cycle-primary-extent";
        "Mod+C" = "column-center";
        "Mod+T" = "window-toggle-floating";
        "Mod+Shift+F" = "window-toggle-fullscreen";
        "Mod+Shift+I" = "window-move-to-workspace-next";
        "Mod+Shift+E" = "window-move-to-workspace-previous";
        "Mod+Shift+N" = "column-move-right";
        "Mod+Shift+A" = "column-move-left";

        # Niri's toggle-window-rule-opacity and screenshot actions have no
        # direct matching Umbriel actions in the documented action list.
      };
    };
  };
}