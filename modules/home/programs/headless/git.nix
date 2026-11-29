{
  flake.modules.homeManager.programs = {
    # the friendly interactive shell.
    programs = {
      git = {
        enable = true;
        settings = {
          user = {
            name = "techwiz";
            email = "thetechwizard@proton.me";
          };
          core.autocrlf = false;
          init.defaultBranch = "main";
          push.autoSetupRemote = true;
        };
        signing = {
          format = "ssh";
          signByDefault = true;
          key = "/home/techwiz/.ssh/id_ed25519";
        };
      }; # syntax-aware diff
      difftastic = {
        enable = true;
        git = {
          enable = true;
          mode = "both";
        };
        jujutsu.enable = true;
      };
      lazygit = {
        enable = true;
        settings = {
          git.overrideGpg = true;
          git.diffRenderers = [
            {type = "extDiff";}
          ];
        };
      };
      jujutsu = {
        enable = true;
      };
    };
  };
}
