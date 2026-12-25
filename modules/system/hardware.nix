{
  lib,
  config,
  ...
}:

let
  cfg = config.modules.system.hardware;
in
{
  options.modules.system.hardware.enable = lib.mkEnableOption "hardware support and NVIDIA GPU";

  config = lib.mkIf cfg.enable (
    lib.mkMerge [
      # hardware
      {
        hardware = {
          graphics.enable = true;
          bluetooth.enable = true;
        };
      }
      # nvidia
      {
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
      }
    ]
  );
}
