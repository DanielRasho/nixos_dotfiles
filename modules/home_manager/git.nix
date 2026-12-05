{...} : {
  programs.git = {
    enable = true;
    settings = {
      user = {
        name  = "Daniel Rayo";
        email = "drayoroldan@gmail.com";
      };
      init.defaultBranch = "main";
    };
  };
}
