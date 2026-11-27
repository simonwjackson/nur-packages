# nixpkgs overlays. `default` adds every package of this repository, taken
# from ../default.nix so the package list is written once.
{
  default =
    final: _prev:
    removeAttrs (import ../default.nix { pkgs = final; }) [
      "lib"
      "overlays"
    ];
}
