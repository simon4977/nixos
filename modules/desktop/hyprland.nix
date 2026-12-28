{
  flake.modules.nixos.hyprland = { pkgs, ... }: {
    programs.hyprland = {
      enable = true;
      package = pkgs.hyprland.overrideAttrs (old: {
        postInstall = (old.postInstall or "") + ''
          printf '#!/bin/sh\nexec %s >/dev/null 2>&1\n' "$out/bin/start-hyprland" > $out/bin/hyprland-quiet
          chmod +x $out/bin/hyprland-quiet
          substituteInPlace $out/share/wayland-sessions/hyprland.desktop \
            --replace "$out/bin/start-hyprland" "$out/bin/hyprland-quiet"
        '';
      });
    };
    environment.sessionVariables = {
      GTK_CSD = "0";
      QT_WAYLAND_DISABLE_WINDOWDECORATION = "1";
      NIXOS_OZONE_WL = "1";
    };
  };

  flake.modules.homeManager.hyprland =
    {
      config,
      lib,
      link,
      pkgs,
      ...
    }:
    let
      c = config.lib.stylix.colors;
      noctalia = lib.getExe config.programs.noctalia.package;
      msg = command: "${noctalia} msg ${command}";
      workspaces = lib.range 1 10;
      key = n: toString (lib.mod n 10);
      rgb = color: "rgb(${color})";
      mkBind = kb: dispatch: {
        _args = [
          kb
          (lib.generators.mkLuaInline dispatch)
        ];
      };
      mkBindLocked = kb: dispatch: {
        _args = [
          kb
          (lib.generators.mkLuaInline dispatch)
          { locked = true; }
        ];
      };
      mkBindMouse = kb: dispatch: {
        _args = [
          kb
          (lib.generators.mkLuaInline dispatch)
          { mouse = true; }
        ];
      };
    in
    {
      home.packages = with pkgs; [
        grim
        nwg-displays
        slurp
      ];

      xdg.configFile."hypr/monitors.lua".source = link "config/hypr/monitors.lua";

      wayland.windowManager.hyprland = {
        enable = true;
        configType = "lua";
        settings = {
          config = {
            input = {
              kb_options = "ctrl:nocaps";
              touchpad = {
                clickfinger_behavior = true;
                natural_scroll = true;
                tap_to_click = true;
                disable_while_typing = true;
              };
            };

            general = {
              gaps_in = 10;
              gaps_out = 10;
              border_size = 4;
              "col.active_border" = lib.mkForce (rgb c.base0A);
              "col.inactive_border" = lib.mkForce (rgb c.base03);
            };

            decoration = {
              border_part_of_window = false;
              rounding = 0;
            };

            group = {
              "col.border_active" = lib.mkForce (rgb c.base0A);
              "col.border_inactive" = lib.mkForce (rgb c.base03);
            };

            animations.enabled = false;

            misc = {
              disable_hyprland_logo = true;
              disable_splash_rendering = true;
              focus_on_activate = true;
            };

            xwayland = {
              force_zero_scaling = true;
            };
          };

          bind = [
            (mkBind "SUPER + RETURN" ''hl.dsp.exec_cmd("${lib.getExe config.programs.foot.package}")'')
            (mkBind "SUPER + B" ''hl.dsp.exec_cmd("${lib.getExe config.programs.zen-browser.package}")'')
            (mkBind "SUPER + D" ''hl.dsp.exec_cmd("${msg "panel-toggle launcher"}")'')
            (mkBind "SUPER + S" ''hl.dsp.exec_cmd("${msg "panel-toggle control-center"}")'')
            (mkBind "SUPER + SHIFT + COMMA" ''hl.dsp.exec_cmd("${msg "settings-toggle"}")'')
            (mkBind "SUPER + ALT + L" ''hl.dsp.exec_cmd("${msg "session lock"}")'')
            (mkBind "ALT + TAB" ''hl.dsp.exec_cmd("${msg "window-switcher hold"}")'')
            (mkBind "ALT + SHIFT + TAB" ''hl.dsp.exec_cmd("${msg "window-switcher hold reverse"}")'')

            (mkBind "SUPER + Q" "hl.dsp.window.close()")
            (mkBind "SUPER + F" ''hl.dsp.window.fullscreen({ mode = "fullscreen" })'')
            (mkBind "SUPER + M" ''hl.dsp.window.fullscreen({ mode = "maximized" })'')
            (mkBind "SUPER + R" "hl.dsp.window.resize({ x = 0.5, y = 0.5 })")
            (mkBind "SUPER + EQUAL" "hl.dsp.window.resize({ x = 10, y = 0, relative = true })")
            (mkBind "SUPER + MINUS" "hl.dsp.window.resize({ x = -10, y = 0, relative = true })")
            (mkBind "SUPER + SHIFT + SPACE" ''hl.dsp.window.float({ action = "toggle" })'')
            (mkBind "SUPER + COMMA" "hl.dsp.group.toggle()")
            (mkBind "SUPER + PERIOD" "hl.dsp.window.move({ out_of_group = true })")

            (mkBind "SUPER + H" ''hl.dsp.focus({ direction = "left" })'')
            (mkBind "SUPER + J" ''hl.dsp.focus({ direction = "down" })'')
            (mkBind "SUPER + K" ''hl.dsp.focus({ direction = "up" })'')
            (mkBind "SUPER + L" ''hl.dsp.focus({ direction = "right" })'')
            (mkBind "SUPER + SHIFT + H" ''hl.dsp.window.move({ direction = "left" })'')
            (mkBind "SUPER + SHIFT + J" ''hl.dsp.window.move({ direction = "down" })'')
            (mkBind "SUPER + SHIFT + K" ''hl.dsp.window.move({ direction = "up" })'')
            (mkBind "SUPER + SHIFT + L" ''hl.dsp.window.move({ direction = "right" })'')
            (mkBind "SUPER + SHIFT + E" "hl.dsp.exit()")

            (mkBind "PRINT" ''hl.dsp.exec_cmd("grim -g \"$(slurp)\"")'')
            (mkBind "CTRL + PRINT" ''hl.dsp.exec_cmd("grim")'')
            (mkBind "ALT + PRINT" ''hl.dsp.exec_cmd("grim -g \"$(hyprctl activewindow -j | jq -r '\"\\(.at[0]),\\(.at[1]) \\(.size[0])x\\(.size[1])\"')\"")'')
          ]
          ++ map (n: mkBind "SUPER + ${key n}" "hl.dsp.focus({ workspace = ${toString n} })") workspaces
          ++ map (
            n: mkBind "SUPER + SHIFT + ${key n}" "hl.dsp.window.move({ workspace = ${toString n} })"
          ) workspaces
          ++ map (b: mkBindLocked b.key ''hl.dsp.exec_cmd("${msg b.cmd}")'') [
            {
              key = "XF86AudioRaiseVolume";
              cmd = "volume-up";
            }
            {
              key = "XF86AudioLowerVolume";
              cmd = "volume-down";
            }
            {
              key = "XF86AudioMute";
              cmd = "volume-mute";
            }
            {
              key = "XF86AudioMicMute";
              cmd = "mic-mute";
            }
            {
              key = "XF86AudioPlay";
              cmd = "media toggle";
            }
            {
              key = "XF86AudioNext";
              cmd = "media next";
            }
            {
              key = "XF86AudioPrev";
              cmd = "media previous";
            }
            {
              key = "XF86MonBrightnessUp";
              cmd = "brightness-up";
            }
            {
              key = "XF86MonBrightnessDown";
              cmd = "brightness-down";
            }
          ]
          ++ [
            (mkBindMouse "SUPER + mouse:272" "hl.dsp.window.drag()")
            (mkBindMouse "SUPER + mouse:273" "hl.dsp.window.resize()")
          ];
        };

        extraConfig = ''
          pcall(require, "monitors")
        '';
      };
    };
}
