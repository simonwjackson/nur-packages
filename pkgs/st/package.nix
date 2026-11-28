# A package in the scale-preview fixture. It is not real: it builds an empty
# folder, so the README can be drawn with 20 entries.
{ runCommand }:
runCommand "st-0.9.2" {
  meta.description = "The suckless terminal, with my config and scrollback";
  passthru.readme = {
    category = "applications";
    icon = "simple-icons/suckless";
  };
} "mkdir $out"
