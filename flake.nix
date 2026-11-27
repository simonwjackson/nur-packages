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
    };
}
