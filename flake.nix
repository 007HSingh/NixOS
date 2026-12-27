{
  description = "NixOS Configuration with flake-parts";

  outputs =
    { self, ... }:
    let
      inputs = (import ./.tack) // {
        self = self // {
          inherit inputs;
        };
      };
    in
    inputs.flake-parts.lib.mkFlake { inherit inputs; } {
      systems = [ "x86_64-linux" ];

      imports = [
        ./flake/checks.nix
        ./flake/hosts.nix
        ./flake/templates.nix
      ];

      perSystem =
        { pkgs, ... }:
        {
          formatter = pkgs.nixfmt;
        };
    };
}
