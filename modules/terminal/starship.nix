{
  flake.modules.homeManager.starship = {
    programs.starship = {
      enable = true;
      enableZshIntegration = false;
      presets = [ "nerd-font-symbols" ];
      settings = {
        cmd_duration = {
          min_time_to_notify = 30000;
          show_notifications = true;
        };
        nix_shell.heuristic = true;
        package.disabled = true;
      };
    };

    programs.zsh.initContent = ''
      (( ''${+functions[prompt_starship_precmd]} )) || eval "$(starship init zsh)"
    '';
  };
}
