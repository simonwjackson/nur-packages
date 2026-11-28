# A package in the scale-preview fixture. It is not real: it builds an empty
# folder, so the README can be drawn with 20 entries.
{ runCommand }:
runCommand "wlsunset-0.4.0" {
  meta.description = "Day and night gamma for Wayland";
  passthru.readme = {
    category = "desktop";
    icon = "lucide/sun";
  };
} "mkdir $out"
