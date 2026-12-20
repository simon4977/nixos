{
  flake.modules.homeManager.git = {
    programs.git = {
      enable = true;
      settings = {
        user = {
          name = "simon4977";
          email = "simonfoley77@protonmail.com";
        };
      };
    };
  };
}
