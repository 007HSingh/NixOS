{
  lib,
  config,
  inputs,
  flakePath,
  ...
}:

let
  cfg = config.modules.system.programs;
in
{
  imports = [ inputs.luciole.nixosModules.default ];

  options.modules.system.programs.enable =
    lib.mkEnableOption "system programs (umbriel, luciole, zsh)";

  config = lib.mkIf cfg.enable {
    programs = {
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
  };
}
