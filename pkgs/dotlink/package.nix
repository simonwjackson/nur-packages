# A package in the scale-preview fixture. It is not real: it builds an empty
# folder, so the README can be drawn with 20 entries.
{ runCommand }:
runCommand "dotlink-0.7.0" {
  meta.description = "Symlinks dotfiles from one tree, and tells you what it would change first";
  passthru.readme = {
    category = "tools";
    icon = "lucide/link";
  };
} "mkdir $out"
