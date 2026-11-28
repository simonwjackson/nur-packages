# A package in the scale-preview fixture. It is not real: it builds an empty
# folder, so the README can be drawn with 20 entries.
{ runCommand }:
runCommand "wayvnc-headless-0.9.1" {
  meta.description = "VNC into a headless Wayland session";
  passthru.readme = {
    category = "desktop";
    icon = "lucide/monitor-smartphone";
  };
} "mkdir $out"
