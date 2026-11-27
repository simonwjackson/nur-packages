# Simon W. Jackson's NUR package set.
#
# NUR calls this file with its own `pkgs`. It returns the packages, plus the
# reserved attributes `lib` and `overlays`. It never imports <nixpkgs>.
{ pkgs }:
{
  # The patch series of each patched upstream, in apply order, for builds
  # that want the patches without this repository's package.
  lib.patches = {
    sms-pc-port = import ./pkgs/sms-pc-port/patches.nix { inherit (pkgs) lib; };
  };

  overlays = import ./overlays;

  sms-pc-port = pkgs.callPackage ./pkgs/sms-pc-port/package.nix { };
}
