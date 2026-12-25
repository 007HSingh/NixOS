{
  lib,
  config,
  ...
}:

let
  cfg = config.modules.system.network;
in
{
  options.modules.system.network.enable = lib.mkEnableOption "networking";

  config = lib.mkIf cfg.enable {
    networking = {
      networkmanager.enable = true;
      nftables.enable = true;
      firewall = {
        enable = true;
        allowedTCPPorts = [ ];
        allowedUDPPorts = [ ];
      };
    };

    services.resolved.enable = true;
  };
}
