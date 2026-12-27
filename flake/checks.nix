{ inputs, ... }:

{
  imports = [ inputs.git-hooks.flakeModule ];

  perSystem =
    { config, pkgs, ... }:
    {
      pre-commit.settings = {
        excludes = [ "(^|/)\\.tack/" ];

        hooks = {
          nixfmt.enable = true;
          statix = {
            enable = true;
            settings.ignore = [
              ".tack/*"
              "**/.tack/*"
            ];
          };
          deadnix.enable = true;
        };
      };

      devShells.default = pkgs.mkShell {
        shellHook = config.pre-commit.installationScript;
        packages = config.pre-commit.settings.enabledPackages;
      };
    };
}
