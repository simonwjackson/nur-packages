# A package in the scale-preview fixture. It is not real: it builds an empty
# folder, so the README can be drawn with 20 entries.
{ runCommand }:
runCommand "mpv-simon-0.39.0" {
  meta.description = "mpv with an OSC that hides the title bar";
  passthru.readme = {
    category = "applications";
    icon = "simple-icons/mpv";
  };
} "mkdir $out"
