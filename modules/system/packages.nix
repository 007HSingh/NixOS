{
  lib,
  config,
  pkgs,
  ...
}:

let
  cfg = config.modules.system.packages;
in
{
  options.modules.system.packages.enable = lib.mkEnableOption "system-wide packages";

  config = lib.mkIf cfg.enable {
    nixpkgs.config.android_sdk.accept_license = true;

    environment.systemPackages = with pkgs; [
      wget2
      git
      file
      xdg-utils
      ddcutil
      ddcutil-service

      brightnessctl
      cliphist
      grim
      slurp
      satty

      podman-compose

      jetbrains.idea
      android-studio
      postman
    ];
  };
}
