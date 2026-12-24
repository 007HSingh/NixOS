{ lib, config, ... }:

let
  cfg = config.modules.system.nvidia;
in
{
  options.modules.system.nvidia.enable = lib.mkEnableOption "NVIDIA GPU with prime sync";

  config = lib.mkIf cfg.enable {
    services.xserver.videoDrivers = [ "nvidia" ];

    # Load at boot; NixOS only does this itself when the X server is enabled.
    boot.kernelModules = [
      "nvidia"
      "nvidia_modeset"
      "nvidia_drm"
    ];

    hardware.nvidia = {
      modesetting.enable = true;
      powerManagement.enable = true;
      powerManagement.finegrained = false;
      open = true;
      package = config.boot.kernelPackages.nvidiaPackages.stable;
      nvidiaSettings = true;
    };

    # Switch to offload mode for lower power use when the discrete GPU is unnecessary.
    specialisation.on-the-go.configuration = {
      system.nixos.tags = [ "on-the-go" ];
      hardware.nvidia = {
        prime = {
          offload = {
            enable = lib.mkForce true;
            enableOffloadCmd = lib.mkForce true;
          };
          sync.enable = lib.mkForce false;
        };
        powerManagement.finegrained = lib.mkForce true;
      };
    };
  };
}
