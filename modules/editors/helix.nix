{
  flake.modules.homeManager.helix =
    { pkgs, repo, ... }:
    let
      flake = ''(builtins.getFlake "${repo}")'';
      host = "${flake}.nixosConfigurations.framework";
    in
    {
      programs.helix = {
        enable = true;
        package = pkgs.evil-helix;
        extraPackages = with pkgs; [
          bash-language-server
          marksman
          nixd
          nixfmt
          prettier
          shellcheck
          shfmt
          stylua
        ];
        settings = {
          editor = {
            line-number = "relative";
            cursorline = true;
            scrolloff = 4;
            color-modes = true;
            default-yank-register = "+";
            popup-border = "all";
            end-of-line-diagnostics = "hint";
            inline-diagnostics.cursor-line = "warning";
            lsp.display-inlay-hints = true;
            cursor-shape = {
              insert = "bar";
              normal = "block";
              select = "underline";
            };
            indent-guides.render = true;
            whitespace.render = {
              tab = "all";
              nbsp = "all";
            };
            auto-save.focus-lost = true;
            soft-wrap.enable = true;
          };
          keys.normal = {
            S-h = "goto_previous_buffer";
            S-l = "goto_next_buffer";
            space.q.q = ":quit-all";
          };
        };
        languages = {
          language-server.nixd.config.nixd = {
            nixpkgs.expr = "import ${flake}.inputs.nixpkgs { }";
            formatting.command = [ "nixfmt" ];
            options = {
              nixos.expr = "${host}.options";
              home-manager.expr = "${host}.options.home-manager.users.type.getSubOptions [ ]";
            };
          };
          language = [
            {
              name = "nix";
              auto-format = true;
              language-servers = [ "nixd" ];
              formatter.command = "nixfmt";
            }
            {
              name = "bash";
              auto-format = true;
              formatter.command = "shfmt";
            }
            {
              name = "markdown";
              auto-format = true;
              language-servers = [ "marksman" ];
              formatter = {
                command = "prettier";
                args = [
                  "--parser"
                  "markdown"
                ];
              };
            }
          ];
        };
      };
    };
}
