{
  flake.modules.nixos.hyprland = {
    programs.hyprland.enable = true;
    environment.sessionVariables.NIXOS_OZONE_WL = "1";
  };

  flake.modules.homeManager.hyprland =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    let
      c = config.lib.stylix.colors.withHashtag;
      noctalia = lib.getExe config.programs.noctalia.package;
      msg = command: "${noctalia} msg ${command}";
      workspaces = lib.range 1 10;
      key = n: toString (lib.mod n 10);
    in
    {
      home.packages = with pkgs; [
        grim
        slurp
      ];

      wayland.windowManager.hyprland = {
        enable = true;
        settings = {
          input = {
            kb_options = "ctrl:nocaps";
            touchpad = {
              natural_scroll = true;
              tap-to-click = true;
              disable_while_typing = true;
            };
          };

          general = {
            gaps_in = 10;
            gaps_out = 10;
            border_size = 4;
            "col.active_border" = "rgb(${c.base0A})";
            "col.inactive_border" = "rgb(${c.base03})";
          };

          decoration = {
            border_part_of_window = false;
            rounding = 0;
          };

          group = {
            "col.border_active" = "rgb(${c.base0A})";
            "col.border_inactive" = "rgb(${c.base03})";
          };

          misc = {
            disable_hyprland_logo = true;
            disable_splash_rendering = true;
            focus_on_activate = true;
          };

          bind = [
            "SUPER, Return, exec, ${lib.getExe config.programs.foot.package}"
            "SUPER, B, exec, ${lib.getExe config.programs.zen-browser.package}"
            "SUPER, D, exec, ${msg "panel-toggle launcher"}"
            "SUPER, S, exec, ${msg "panel-toggle control-center"}"
            "SUPER SHIFT, comma, exec, ${msg "settings-toggle"}"
            "SUPER ALT, L, exec, ${msg "session lock"}"
            "ALT, Tab, exec, ${msg "window-switcher hold"}"
            "ALT SHIFT, Tab, exec, ${msg "window-switcher hold reverse"}"

            "SUPER, Q, closewindow"
            "SUPER, F, fullscreen, 0"
            "SUPER, M, fullscreen, 1"
            "SUPER, R, resizeactive, exact 0.5 0.5"
            "SUPER, Equal, resizeactive, 10 0"
            "SUPER, Minus, resizeactive, -10 0"
            "SUPER SHIFT, Space, togglefloating"
            "SUPER, Comma, togglegroup"
            "SUPER, Period, moveoutofgroup"

            "SUPER, H, movefocus, l"
            "SUPER, J, movefocus, d"
            "SUPER, K, movefocus, u"
            "SUPER, L, movefocus, r"
            "SUPER SHIFT, H, movewindow, l"
            "SUPER SHIFT, J, movewindow, d"
            "SUPER SHIFT, K, movewindow, u"
            "SUPER SHIFT, L, movewindow, r"

            "SUPER SHIFT, E, exit"
          ]
          ++ map (n: "SUPER, ${key n}, workspace, ${toString n}") workspaces
          ++ map (n: "SUPER SHIFT, ${key n}, movetoworkspacesilent, ${toString n}") workspaces;

          bindl = [
            ", XF86AudioRaiseVolume, exec, ${msg "volume-up"}"
            ", XF86AudioLowerVolume, exec, ${msg "volume-down"}"
            ", XF86AudioMute, exec, ${msg "volume-mute"}"
            ", XF86AudioMicMute, exec, ${msg "mic-mute"}"
            ", XF86AudioPlay, exec, ${msg "media toggle"}"
            ", XF86AudioNext, exec, ${msg "media next"}"
            ", XF86AudioPrev, exec, ${msg "media previous"}"
            ", XF86MonBrightnessUp, exec, ${msg "brightness-up"}"
            ", XF86MonBrightnessDown, exec, ${msg "brightness-down"}"
          ];

          bindm = [
            "SUPER, mouse:272, movewindow"
            "SUPER, mouse:273, resizewindow"
          ];
        };

        extraConfig = ''
          bind = PRINT, exec, grim -g "$(slurp)"
          bind = CTRL, PRINT, exec, grim
          bind = ALT, PRINT, exec, grim -g "$(hyprctl activewindow -j | jq -r '"\(.at[0]),\(.at[1]) \(.size[0])x\(.size[1])")')"
        '';
      };
    };
}
