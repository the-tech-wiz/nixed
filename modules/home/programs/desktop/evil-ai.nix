{
  flake.modules.homeManager.programs = {
    programs.opencode = {
      enable = true;
      settings = {
        cursor = {
          style = "line";
          blinking = false;
        };
        session.thinking = "show";
      };
    };
  };
}
