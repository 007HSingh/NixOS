{
  lib,
  config,
  pkgs,
  flakePath,
  ...
}:

let
  cfg = config.modules.home.packages;
in
{
  options.modules.home.packages.enable = lib.mkEnableOption "user packages";

  config = lib.mkIf cfg.enable {
    programs = {
      nix-index-database.comma.enable = true;
      java = {
        enable = true;
        package = pkgs.jdk21;
      };
      devenv = {
        enable = true;
        enableZshIntegration = true;
      };
      obsidian = {
        enable = true;
        cli.enable = true;
        vaults.Notes.target = "Notes";
      };
    };

    home.packages = with pkgs; [
      poppler-utils

      (discord.override {
        withVencord = true;
      })

      unzip
      zip
      p7zip
      jq
      yq
      nix-output-monitor
      nix-tree
      typioca
      evtest
      ffmpeg

      wl-clipboard
      playerctl
    ];

    home = {
      pointerCursor.enable = true;

      sessionVariables = {
        BROWSER = "firefox";
        TERMINAL = "kitty";
        NH_FLAKE = flakePath;
        ELECTRON_OZONE_PLATFORM_HINT = "auto";
      };
    };
  };
}
