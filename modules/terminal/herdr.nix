{
  flake.modules.homeManager.herdr =
    { config, ... }:
    let
      c = config.lib.stylix.colors.withHashtag;
    in
    {
      programs.herdr = {
        enable = true;
        settings = {
          experimental = {
            pane_history = true;
          };
          keys = {
            focus_pane_down = "ctrl+j";
            focus_pane_left = "ctrl+h";
            focus_pane_right = "ctrl+l";
            focus_pane_up = "ctrl+k";
            new_workspace = "prefix+n";
            next_tab = "";
            prefix = "ctrl+a";
            previous_tab = "";
            switch_tab = "ctrl+1..9";
          };
          onboarding = false;
          theme = {
            auto_switch = false;
            custom = with c; {
              accent = base0A;
              panel_bg = base00;
              sidebar_bg = base00;
              active_row_bg = base01;
              selection_bg = base02;
              surface0 = base01;
              surface1 = base02;
              surface_dim = base02;
              overlay0 = base03;
              overlay1 = base04;
              text = base05;
              subtext0 = base04;
              mauve = base0E;
              green = base0B;
              yellow = base0A;
              red = base08;
              blue = base0D;
              teal = base0C;
              peach = base09;
            };
            name = "gruvbox";
          };
          ui = {
            prompt_new_tab_name = false;
            prompt_new_workspace_name = true;
            sidebar_collapsed_mode = "hidden";
            sound = {
              enabled = false;
            };
          };
          update = {
            version_check = false;
          };
        };
      };
    };
}
