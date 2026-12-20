{
  flake.modules.nixos.niri = {
    programs.niri.enable = true;
    environment.sessionVariables.NIXOS_OZONE_WL = "1";
  };

  flake.modules.homeManager.niri =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    let
      c = config.lib.stylix.colors.withHashtag;
      noctalia = lib.getExe config.programs.noctalia.package;
      msg = command: ''spawn-sh "${noctalia} msg ${command}";'';
      workspaces = lib.range 1 10;
      key = n: toString (lib.mod n 10);
      perWorkspace = f: lib.concatMapStringsSep "\n" (n: "    ${f (key n) (toString n)}") workspaces;
    in
    {
      home.packages = [ pkgs.xwayland-satellite ];

      xdg.configFile."niri/config.kdl".source = pkgs.writeTextFile {
        name = "config.kdl";
        checkPhase = "${lib.getExe pkgs.niri} validate -c $target";
        text = ''
          input {
              keyboard {
                  xkb {
                      options "ctrl:nocaps"
                  }
              }
              touchpad {
                  tap
                  natural-scroll
                  dwt
              }
              mouse {
                  accel-profile "flat"
              }
          }

          layout {
              gaps 10
              center-focused-column "never"
              default-column-width { proportion 0.5; }
              preset-column-widths {
                  proportion 0.33333
                  proportion 0.5
                  proportion 0.66667
              }
              focus-ring {
                  width 4
                  active-color "${c.base0A}"
                  inactive-color "${c.base03}"
              }
              border {
                  off
              }
          }

          overview {
              backdrop-color "${c.base00}"
          }

          prefer-no-csd
          screenshot-path null

          hotkey-overlay {
              skip-at-startup
          }

          window-rule {
              match app-id="dev.noctalia.Noctalia"
              open-floating true
              default-column-width { fixed 1080; }
              default-window-height { fixed 920; }
          }

          debug {
              honor-xdg-activation-with-invalid-serial
          }

          binds {
              Mod+Return { spawn "${lib.getExe config.programs.foot.package}"; }
              Mod+B { spawn "${lib.getExe config.programs.zen-browser.package}"; }
              Mod+D { ${msg "panel-toggle launcher"} }
              Mod+S { ${msg "panel-toggle control-center"} }
              Mod+Shift+Comma { ${msg "settings-toggle"} }
              Mod+Alt+L { ${msg "session lock"} }
              Alt+Tab { ${msg "window-switcher hold"} }
              Alt+Shift+Tab { ${msg "window-switcher hold reverse"} }

              Mod+Q { close-window; }
              Mod+F { fullscreen-window; }
              Mod+M { maximize-column; }
              Mod+R { switch-preset-column-width; }
              Mod+O repeat=false { toggle-overview; }
              Mod+Equal { set-column-width "+10%"; }
              Mod+Minus { set-column-width "-10%"; }
              Mod+Shift+Space { toggle-window-floating; }
              Mod+Shift+Slash { toggle-column-tabbed-display; }
              Mod+Comma { consume-window-into-column; }
              Mod+Period { expel-window-from-column; }

              Mod+H { focus-column-left; }
              Mod+J { focus-window-or-workspace-down; }
              Mod+K { focus-window-or-workspace-up; }
              Mod+L { focus-column-right; }
              Mod+Shift+H { move-column-left; }
              Mod+Shift+J { move-window-down-or-to-workspace-down; }
              Mod+Shift+K { move-window-up-or-to-workspace-up; }
              Mod+Shift+L { move-column-right; }

          ${perWorkspace (k: n: "Mod+${k} { focus-workspace ${n}; }")}
          ${perWorkspace (k: n: "Mod+Shift+${k} { move-column-to-workspace ${n}; }")}

              XF86AudioRaiseVolume allow-when-locked=true { ${msg "volume-up"} }
              XF86AudioLowerVolume allow-when-locked=true { ${msg "volume-down"} }
              XF86AudioMute allow-when-locked=true { ${msg "volume-mute"} }
              XF86AudioMicMute allow-when-locked=true { ${msg "mic-mute"} }
              XF86AudioPlay allow-when-locked=true { ${msg "media toggle"} }
              XF86AudioNext allow-when-locked=true { ${msg "media next"} }
              XF86AudioPrev allow-when-locked=true { ${msg "media previous"} }
              XF86MonBrightnessUp allow-when-locked=true { ${msg "brightness-up"} }
              XF86MonBrightnessDown allow-when-locked=true { ${msg "brightness-down"} }

              Print { screenshot; }
              Ctrl+Print { screenshot-screen; }
              Alt+Print { screenshot-window; }

              Mod+Shift+E { quit; }
          }
        '';
      };
    };
}
