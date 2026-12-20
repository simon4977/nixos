{
  flake.modules.homeManager.neovim =
    {
      config,
      lib,
      link,
      pkgs,
      ...
    }:
    let
      colors = config.lib.stylix.colors.withHashtag;
      bases = map (d: "base0${d}") (lib.stringToCharacters "0123456789ABCDEF");
    in
    {
      stylix.targets.neovim.enable = false;

      xdg.configFile."stylix/nvim-colors.lua".text = ''
        return {
        ${lib.concatMapStrings (b: "  ${b} = \"${colors.${b}}\",\n") bases}}
      '';

      programs.neovim = {
        enable = true;
        defaultEditor = true;
        sideloadInitLua = true;

        plugins = with pkgs.vimPlugins; [
          blink-cmp
          conform-nvim
          flash-nvim
          friendly-snippets
          gitsigns-nvim
          grug-far-nvim
          lualine-nvim
          mini-nvim
          noice-nvim
          nvim-lint
          nvim-lspconfig
          (nvim-treesitter.withPlugins (
            p: with p; [
              bash
              c
              diff
              dtd
              git_config
              git_rebase
              gitattributes
              gitcommit
              gitignore
              html
              javascript
              jsdoc
              json
              lua
              luadoc
              luap
              markdown
              markdown_inline
              nix
              printf
              python
              query
              regex
              toml
              tsx
              typescript
              vim
              vimdoc
              xml
              yaml
              zsh
            ]
          ))
          nvim-treesitter-textobjects
          nvim-ts-autotag
          render-markdown-nvim
          snacks-nvim
          todo-comments-nvim
          trouble-nvim
          ts-comments-nvim
          which-key-nvim
          yanky-nvim
        ];

        extraPackages = with pkgs; [
          bash-language-server
          ghostscript
          imagemagick
          lua-language-server
          markdown-toc
          markdownlint-cli2
          marksman
          mermaid-cli
          nixd
          nixfmt
          prettier
          shellcheck
          shfmt
          stylua
          tectonic
        ];
      };

      xdg.configFile.nvim.source = link "config/nvim";
    };
}
