# A package in the scale-preview fixture. It is not real: it builds an empty
# folder, so the README can be drawn with 20 entries.
{ runCommand }:
runCommand "scanrs-1.5.0" {
  meta.description = "A scanner frontend, with duplex fixed";
  passthru.readme = {
    category = "applications";
    icon = "lucide/scan";
  };
} "mkdir $out"
