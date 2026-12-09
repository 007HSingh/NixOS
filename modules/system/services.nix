{
  lib,
  config,
  pkgs,
  ...
}:

let
  cfg = config.modules.system.services;
in
{
  options.modules.system.services.enable = lib.mkEnableOption "system services";

  config = lib.mkIf cfg.enable {
    time.timeZone = "Asia/Kolkata";
    i18n.defaultLocale = "en_US.UTF-8";

    services = {
      power-profiles-daemon.enable = true;
      upower.enable = true;
      fstrim.enable = true;
      gvfs = {
        enable = true;
        package = pkgs.gvfs;
      };
      udisks2.enable = true;
      oo7.enable = true;
    };

    systemd.oomd.enable = true;

    virtualisation = {
      containers.registries.settings.registries.search.registries = [ "docker.io" ];
      podman = {
        enable = true;
        # Provide Docker-compatible CLI commands backed by Podman.
        dockerCompat = true;
        defaultNetwork.settings = {
          dns_enabled = true;
        };
      };
    };
  };
}
