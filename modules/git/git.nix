{
  flake.modules.homeManager.git = {
    programs.git = {
      enable = true;
      lfs.enable = true;
      settings = {
        user = {
          name = "simon4977";
          email = "simonfoley77@protonmail.com";
        };
        credential."https://github.com".helper = "!gh auth git-credential";
      };
    };
  };
}
