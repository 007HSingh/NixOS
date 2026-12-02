{ inputs }:
{
  mkHost =
    {
      hostname,
      system ? "x86_64-linux",
      users ? [ ],
      # Override when the repo is elsewhere or no user is supplied.
      flakePath ? "/home/${builtins.head users}/nixos-config",
    }:
    let
      specialArgs = {
        inherit inputs users flakePath;
      };
    in
    inputs.nixpkgs.lib.nixosSystem {
      inherit system specialArgs;
      modules = [
        ../hosts/${hostname}

        inputs.self.nixosModules.all

        inputs.stylix.nixosModules.stylix

        inputs.catppuccin.nixosModules.catppuccin

        inputs.sops-nix.nixosModules.sops

        inputs.home-manager.nixosModules.home-manager
        {
          home-manager = {
            useGlobalPkgs = true;
            useUserPackages = true;
            backupFileExtension = "backup";
            extraSpecialArgs = specialArgs;

            users = builtins.listToAttrs (
              map (username: {
                name = username;
                value = {
                  imports = [
                    inputs.self.homeManagerModules.all

                    ../users/${username}.nix

                    inputs.spicetify.homeManagerModules.default
                    inputs.catppuccin.homeModules.catppuccin
                    inputs.nix-index-database.homeModules.nix-index
                    inputs.sops-nix.homeManagerModules.sops
                  ];
                };
              }) users
            );
          };
        }
      ];
    };
}
