# A package in the scale-preview fixture. It is not real: it builds an empty
# folder, so the README can be drawn with 20 entries.
{ runCommand }:
runCommand "netpeek-0.12.3" {
  meta.description = "Who's on your network, live";
  passthru.readme = {
    category = "applications";
    icon = "lucide/network";
  };
} "mkdir $out"
