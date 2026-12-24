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

    services.fwupd.enable = true;

    # Route Docker-compatible clients to Podman's per-user API socket.
    environment.sessionVariables.DOCKER_HOST = "unix://\${XDG_RUNTIME_DIR}/podman/podman.sock";

    virtualisation.podman = {
      enable = true;
      # Provide Docker-compatible CLI commands backed by Podman.
      dockerCompat = true;
      defaultNetwork.settings = {
        dns_enabled = true;
      };
    };
  };
}
