{ inputs, ... }:
{
  flake.modules.homeManager.gitui =
    { config, ... }:
    let
      c = config.lib.stylix.colors.withHashtag;
      syntaxTheme = config.lib.stylix.colors {
        template = builtins.readFile "${inputs.stylix}/modules/bat/base16-stylix.tmTheme.mustache";
        extension = ".tmTheme";
      };
    in
    {
      stylix.targets.gitui.enable = false;

      programs.gitui = {
        enable = true;
        keyConfig = ''
          (
              open_help: Some(( code: F(1), modifiers: "")),

              move_left: Some(( code: Char('h'), modifiers: "")),
              move_right: Some(( code: Char('l'), modifiers: "")),
              move_up: Some(( code: Char('k'), modifiers: "")),
              move_down: Some(( code: Char('j'), modifiers: "")),

              popup_up: Some(( code: Char('p'), modifiers: "CONTROL")),
              popup_down: Some(( code: Char('n'), modifiers: "CONTROL")),
              page_up: Some(( code: Char('b'), modifiers: "CONTROL")),
              page_down: Some(( code: Char('f'), modifiers: "CONTROL")),
              home: Some(( code: Char('g'), modifiers: "")),
              end: Some(( code: Char('G'), modifiers: "SHIFT")),
              shift_up: Some(( code: Char('K'), modifiers: "SHIFT")),
              shift_down: Some(( code: Char('J'), modifiers: "SHIFT")),

              edit_file: Some(( code: Char('I'), modifiers: "SHIFT")),

              status_reset_item: Some(( code: Char('U'), modifiers: "SHIFT")),

              diff_reset_lines: Some(( code: Char('u'), modifiers: "")),
              diff_stage_lines: Some(( code: Char('s'), modifiers: "")),

              stashing_save: Some(( code: Char('w'), modifiers: "")),
              stashing_toggle_index: Some(( code: Char('m'), modifiers: "")),

              stash_open: Some(( code: Char('l'), modifiers: "")),

              abort_merge: Some(( code: Char('M'), modifiers: "SHIFT")),
          )
        '';
        theme = ''
          (
              selected_tab: Some("${c.base0A}"),
              command_fg: Some("${c.base06}"),
              selection_bg: Some("${c.base02}"),
              selection_fg: Some("${c.base06}"),
              cmdbar_bg: Some("${c.base01}"),
              disabled_fg: Some("${c.base04}"),
              diff_line_add: Some("${c.base0B}"),
              diff_line_delete: Some("${c.base08}"),
              diff_file_added: Some("${c.base0B}"),
              diff_file_removed: Some("${c.base08}"),
              diff_file_moved: Some("${c.base0E}"),
              diff_file_modified: Some("${c.base0A}"),
              commit_hash: Some("${c.base0E}"),
              commit_time: Some("${c.base0C}"),
              commit_author: Some("${c.base0B}"),
              danger_fg: Some("${c.base08}"),
              push_gauge_bg: Some("${c.base0D}"),
              push_gauge_fg: Some("${c.base00}"),
              tag_fg: Some("${c.base0E}"),
              branch_fg: Some("${c.base0A}"),
              block_title_focused: Some("${c.base09}"),
              syntax: Some("stylix"),
          )
        '';
      };

      xdg.configFile."gitui/stylix.tmTheme".source = syntaxTheme;
    };
}
