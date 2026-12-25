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
  options.modules.system.services.enable = lib.mkEnableOption "system services and security";

  config = lib.mkIf cfg.enable (
    lib.mkMerge [
      # services
      {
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
      }
      # security
      {
        security = {
          rtkit.enable = true;
          soteria.enable = true;
          polkit.enable = true;
          apparmor.enable = true;
          pam = {
            services.greetd.oo7.enable = true;
            loginLimits = [
              {
                domain = "@wheel";
                item = "nofile";
                type = "soft";
                value = "524288";
              }
              {
                domain = "@wheel";
                item = "nofile";
                type = "hard";
                value = "1048576";
              }
              {
                domain = "@wheel";
                item = "memlock";
                type = "soft";
                value = "65536";
              }
              {
                domain = "@wheel";
                item = "memlock";
                type = "hard";
                value = "65536";
              }
            ];
          };
        };
      }
    ]
  );
}
