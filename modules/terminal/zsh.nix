{
  flake.modules.homeManager.zsh = { config, repo, ... }: {
    programs.zsh = {
      enable = true;
      dotDir = config.home.homeDirectory;
      enableCompletion = false;
      defaultKeymap = "viins";
      autosuggestion.enable = true;
      syntaxHighlighting.enable = true;
      history = {
        size = 50000;
        save = 50000;
        share = true;
        ignoreAllDups = true;
        ignoreSpace = true;
        extended = true;
      };
      localVariables.KEYTIMEOUT = 1;
      shellAliases = {
        c = "clear";
        nfu = "nix flake update --flake ${repo}";
        sz = "source ~/.zshrc";
      };
      initContent = ''
        export PATH="$HOME/.local/bin:$PATH"

        nrs() {
          local repo=~/nixos committed=
          if [[ -n $(git -C $repo status --porcelain) ]]; then
            git -C $repo add -A
            git -C $repo commit -q -m "''${1:-update: $(git -C $repo diff --cached --name-only | xargs -n1 basename | sed 's/\.nix$//' | sort -u | paste -sd, - | sed 's/,/, /g')}" || return
            committed=1
          fi
          sudo nixos-rebuild switch --flake $repo || { [[ -n $committed ]] && git -C $repo reset -q --soft HEAD~1; return 1; }
        }

        _tab_accept_or_complete() {
          if [[ -n $POSTDISPLAY ]]; then
            zle autosuggest-accept
          else
            zle expand-or-complete
          fi
        }
        zle -N _tab_accept_or_complete
        bindkey -M viins '^I' _tab_accept_or_complete

        [ -f "$HOME/.config/zsh/secrets.zsh" ] && source "$HOME/.config/zsh/secrets.zsh"
      '';
    };
  };

  flake.modules.nixos.zsh = { pkgs, ... }: {
    programs.zsh.enable = true;
    users.defaultUserShell = pkgs.zsh;
  };
}
