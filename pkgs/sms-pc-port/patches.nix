# The patch series in apply order, read from ./series so no Nix file lists
# patch names. Blank lines and lines that start with # are comments.
{ lib }:
let
  lines = lib.splitString "\n" (builtins.readFile ./series);
  names = lib.filter (line: line != "" && !lib.hasPrefix "#" line) lines;
in
map (name: ./. + "/${name}") names
