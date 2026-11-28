# Simon W. Jackson's NUR package set: the scale-preview fixture.
#
# On this branch every folder in pkgs/ with a package.nix is a package, so
# the fixture's commits each add a folder and nothing else. NUR calls this
# file with its own `pkgs`. It never imports <nixpkgs>.
{ pkgs }:
let
  dirs = builtins.attrNames (pkgs.lib.filterAttrs (n: t: t == "directory" && builtins.pathExists (./pkgs + "/${n}/package.nix")) (builtins.readDir ./pkgs));
in
{
  lib.patches = {
    sms-pc-port = import ./pkgs/sms-pc-port/patches.nix { inherit (pkgs) lib; };
  };

  overlays = import ./overlays;
}
// pkgs.lib.genAttrs dirs (n: pkgs.callPackage (./pkgs + "/${n}/package.nix") { })
