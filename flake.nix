{
  description = "Simon W. Jackson's NUR package set";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs =
    { self, nixpkgs }:
    let
      # The only system the packages are built and tested on.
      systems = [ "x86_64-linux" ];
      forAllSystems = nixpkgs.lib.genAttrs systems;
      nur = system: import ./default.nix { pkgs = nixpkgs.legacyPackages.${system}; };
    in
    {
      legacyPackages = forAllSystems nur;
      packages = forAllSystems (
        system: nixpkgs.lib.filterAttrs (_: nixpkgs.lib.isDerivation) self.legacyPackages.${system}
      );
      lib.patches = {
        sms-pc-port = import ./pkgs/sms-pc-port/patches.nix { inherit (nixpkgs) lib; };
      };
      overlays = import ./overlays;
      # Scale-preview fixture: every folder in modules/nixos is a module.
      nixosModules =
        if builtins.pathExists ./modules/nixos then
          builtins.mapAttrs (n: _: import (./modules/nixos + "/${n}")) (builtins.readDir ./modules/nixos)
        else
          { };
      # The README lint's offline checks, on README.md and on its fixtures.
      # The generated blocks need GitHub and nix, so that check runs only
      # from scripts/lint-readme.
      checks = forAllSystems (
        system:
        let
          pkgs = nixpkgs.legacyPackages.${system};
        in
        {
          readme = pkgs.runCommandCC "lint-readme" { nativeBuildInputs = [ pkgs.rustc ]; } ''
            rustc --edition 2021 --crate-name lint_readme -o lint ${./scripts/lint-readme}
            ./lint --offline ${self}/README.md
            ./lint --offline ${self}/scripts/tests/lint/good.md
            for bad in ${self}/scripts/tests/lint/bad-*.md; do
              if ./lint --offline "$bad" > /dev/null 2>&1; then
                echo "lint-readme passed $bad, which it must fail" >&2
                exit 1
              fi
            done
            touch $out
          '';
        }
      );
    };
}
