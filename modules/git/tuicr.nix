{ inputs, ... }:
{
  flake.modules.homeManager.tuicr =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    let
      colors = config.lib.stylix.colors;
      c = colors.withHashtag;
      toml = pkgs.formats.toml { };
      tint =
        base: color:
        "#"
        +
          lib.concatMapStrings
            (
              ch:
              let
                mix =
                  (lib.toInt colors."${base}-rgb-${ch}" * 85 + lib.toInt colors."${color}-rgb-${ch}" * 15) / 100;
              in
              lib.fixedWidthString 2 "0" (lib.toLower (lib.toHexString mix))
            )
            [
              "r"
              "g"
              "b"
            ];
    in
    {
      home.packages = [ pkgs.tuicr ];

      xdg.configFile."tuicr/config.toml".source = toml.generate "tuicr-config.toml" {
        leader = " ";
        comment_vim = true;
        diff_view = "side-by-side";
        relative_line_numbers = true;
        single_file_view = true;
        theme = "stylix";
        no_update_check = true;
        diff_watch_interval_ms = 1000;
        scroll_offset = 4;
        show_file_list = false;
        show_commits = false;
      };

      xdg.configFile."tuicr/themes/stylix.toml".source = toml.generate "tuicr-stylix.toml" (
        with c;
        {
          panel_bg = base00;
          bg_highlight = base01;
          fg_primary = base05;
          fg_secondary = base06;
          fg_dim = base03;

          diff_add = base0B;
          diff_add_bg = tint "base00" "base0B";
          diff_del = base08;
          diff_del_bg = tint "base00" "base08";
          diff_context = base05;
          diff_hunk_header = base0D;
          expanded_context_fg = base04;

          syntax_add_bg = tint "base00" "base0B";
          syntax_del_bg = tint "base00" "base08";
          syntax_theme = "stylix.tmTheme";

          file_added = base0B;
          file_modified = base0A;
          file_deleted = base08;
          file_renamed = base0E;

          reviewed = base0B;
          pending = base0A;

          comment_note = base0D;
          comment_suggestion = base0C;
          comment_issue = base08;
          comment_praise = base0B;

          border_focused = base0A;
          border_unfocused = base02;
          status_bar_bg = base01;
          cursor_color = base09;
          cursor_line_bg = base01;
          branch_name = base0C;
          help_indicator = base03;

          message_info_fg = base00;
          message_info_bg = base0C;
          message_warning_fg = base00;
          message_warning_bg = base0A;
          message_error_fg = base00;
          message_error_bg = base08;
          update_badge_fg = base00;
          update_badge_bg = base09;

          mode_fg = base00;
          mode_bg = base0B;
        }
      );

      xdg.configFile."tuicr/themes/stylix.tmTheme".source = colors {
        template = builtins.readFile "${inputs.stylix}/modules/bat/base16-stylix.tmTheme.mustache";
        extension = ".tmTheme";
      };
    };
}
