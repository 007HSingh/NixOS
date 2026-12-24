{ inputs, ... }:

{
  perSystem =
    { pkgs, ... }:
    let
      lint =
        name: tool: command:
        pkgs.runCommand name { nativeBuildInputs = [ tool ]; } ''
          cd ${inputs.self}
          ${command}
          touch $out
        '';
    in
    {
      checks = {
        formatting = lint "formatting" pkgs.nixfmt "find . -name '*.nix' -exec nixfmt --check {} +";
        statix = lint "statix" pkgs.statix "statix check .";
        deadnix = lint "deadnix" pkgs.deadnix "deadnix --fail .";
      };
    };
}
