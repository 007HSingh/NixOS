{
  lib,
  config,
  ...
}:

let
  cfg = config.modules.system.security;
in
{
  options.modules.system.security.enable = lib.mkEnableOption "security (polkit, apparmor)";

  config = lib.mkIf cfg.enable {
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
  };
}
