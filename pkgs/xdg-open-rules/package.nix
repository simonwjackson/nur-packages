# A package in the scale-preview fixture. It is not real: it builds an empty
# folder, so the README can be drawn with 20 entries.
{ runCommand }:
runCommand "xdg-open-rules-1.2.0" {
  meta.description = "Opens each kind of link with the program you choose";
  passthru.readme = {
    category = "desktop";
    icon = "lucide/external-link";
  };
} "mkdir $out"
