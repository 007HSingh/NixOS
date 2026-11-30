{
  lib,
  config,
  pkgs,
  users,
  ...
}:

let
  cfg = config.modules.system.security;
in
{
  options.modules.system.security.enable = lib.mkEnableOption "security (polkit, doas, apparmor)";

  config = lib.mkIf cfg.enable {
    security = {
      rtkit.enable = true;
      polkit.enable = true;
      apparmor = {
        enable = true;
        killUnconfinedConfinables = true;
      };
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

      doas = {
        enable = true;
        extraRules = map (u: {
          users = [ u ];
          keepEnv = true;
        }) users;
      };
    };

    systemd.user.services.polkit-agent = {
      description = "Soteria polkit authentication agent";
      wantedBy = [ "graphical-session.target" ];
      wants = [ "graphical-session.target" ];
      after = [ "graphical-session.target" ];
      serviceConfig = {
        Type = "simple";
        ExecStart = "${pkgs.soteria}/bin/soteria";
        Restart = "on-failure";
        RestartSec = 1;
        TimeoutStopSec = 10;
      };
    };

  };
}
