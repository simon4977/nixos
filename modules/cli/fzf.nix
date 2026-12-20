{
  flake.modules.homeManager.fzf = {
    programs.fzf = {
      enable = true;
      defaultCommand = "fd --type f --hidden --exclude .git";
      fileWidget.command = "fd --type f --hidden --exclude .git";
      changeDirWidget.command = "fd --type d --hidden --exclude .git";
    };

    programs.zsh.initContent = ''
      _fzf_compgen_path() { fd --hidden --exclude .git . "$1"; }
      _fzf_compgen_dir() { fd --type d --hidden --exclude .git . "$1"; }
      bindkey -M vicmd '^R' redo
    '';
  };
}
