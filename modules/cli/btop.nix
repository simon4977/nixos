{
  flake.modules.homeManager.btop = {
    programs.btop = {
      enable = true;
      settings = {
        proc_sorting = "memory";
        save_config_on_exit = false;
        show_disks = false;
        shown_boxes = "net proc cpu mem";
      };
    };
  };
}
