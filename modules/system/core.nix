{
  lib,
  config,
  inputs,
  pkgs,
  flakePath,
  ...
}:

let
  cfg = config.modules.system.core;
in
{
  imports = [
    inputs.luciole.nixosModules.default
  ];

  options.modules.system.core.enable = lib.mkEnableOption "core system settings";

  config = lib.mkIf cfg.enable (
    lib.mkMerge [
      # nix
      {
        nix = {
          optimise.automatic = true;
          settings = {
            experimental-features = [
              "nix-command"
              "flakes"
            ];
            max-jobs = "auto";
            cores = 0;
            substituters = [
              "https://cache.nixos.org"
              "https://nix-community.cachix.org"
              "https://noctalia.cachix.org"
            ];
            trusted-public-keys = [
              "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY="
              "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
              "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
            ];
          };
        };

        nixpkgs.config.allowUnfree = true;

        nixpkgs.overlays = [
          inputs.nur.overlays.default
        ];
      }
      # boot
      {
        boot = {
          plymouth.enable = true;

          kernelParams = [
            "quiet"
            "loglevel=3"
            "rd.systemd.show_status=0"
            "udev.log_level=3"
            "acpi_backlight=native"
          ];

          loader = {
            efi.canTouchEfiVariables = true;
            grub = {
              enable = true;
              efiSupport = true;
              device = "nodev";
              useOSProber = true;
              configurationLimit = 10;
            };
          };

          kernelPackages = pkgs.linuxPackages_latest;

          kernel.sysctl = {
            "vm.swappiness" = 10;
            "vm.vfs_cache_pressure" = 50;
            "vm.dirty_ratio" = 10;
            "vm.dirty_background_ratio" = 5;
          };

          blacklistedKernelModules = [ "uvcvideo" ];
        };
      }
      # users
      {
        users.users.harsh = {
          isNormalUser = true;
          shell = pkgs.zsh;
          description = "Harsh Singh";
          extraGroups = [
            "networkmanager"
            "wheel"
            "video"
            "audio"
          ];
          packages = with pkgs; [
            tree
          ];
        };
      }
      # packages
      {
        nixpkgs.config.android_sdk.accept_license = true;

        environment.systemPackages = with pkgs; [
          wget2
          git
          file
          xdg-utils
          ddcutil
          ddcutil-service

          brightnessctl
          grim
          slurp
          satty

          podman-compose

          intellij-idea
          android-studio
          postman
        ];
      }
      # memory
      {
        zramSwap.enable = true;
      }
      # programs
      {
        programs = {
          tack.enable = true;

          umbriel.enable = true;

          nh = {
            enable = true;
            clean = {
              enable = true;
              extraArgs = "--keep-since 4d --keep 1";
            };
            flake = flakePath;
          };

          nix-ld.enable = true;

          gpu-screen-recorder.enable = true;

          zsh = {
            enable = true;
            shellAliases = {
              generations = "sudo nix-env --list-generations --profile /nix/var/nix/profiles/system";
            };
          };

          luciole.enable = true;

          dconf.enable = true;
        };
      }
    ]
  );
}
