# A package in the scale-preview fixture. It is not real: it builds an empty
# folder, so the README can be drawn with 20 entries.
{ runCommand }:
runCommand "hush-0.4.2" {
  meta.description = "Mutes notifications while you're presenting";
  passthru.readme = {
    category = "desktop";
    icon = "lucide/bell-off";
  };
} "mkdir $out"
