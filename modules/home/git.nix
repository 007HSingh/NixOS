{ lib, config, ... }:

let
  cfg = config.modules.home.git;
in
{
  options.modules.home.git.enable = lib.mkEnableOption "git configuration";

  config = lib.mkIf cfg.enable {
    programs.git = {
      enable = true;
      settings = {
        user.name = "Harsh Singh";
        user.email = "singhharsh25032008@gmail.com";
        init.defaultBranch = "main";

        diff.colorMoved = "default";

        alias = {
          st = "status";
          co = "checkout";
          br = "branch";
          ci = "commit";
          lg = "log --oneline --graph --decorate";
        };
      };
    };

    programs.delta = {
      enable = true;
      enableGitIntegration = true;
      options = {
        side-by-side = true;
        line-numbers = true;
        navigate = true;
        hyperlinks = true;
      };
    };

    catppuccin.delta = {
      enable = true;
      flavor = "mocha";
    };
  };
}
