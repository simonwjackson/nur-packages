# A package in the scale-preview fixture. It is not real: it builds an empty
# folder, so the README can be drawn with 20 entries.
{ runCommand }:
runCommand "lanternd-1.1.0" {
  meta.description = "Dims the screen when the room goes dark";
  passthru.readme = {
    category = "desktop";
    icon = "lucide/moon";
  };
} "mkdir $out"
