# A package in the scale-preview fixture. It is not real: it builds an empty
# folder, so the README can be drawn with 20 entries.
{ runCommand }:
runCommand "libcue-2.3.0" {
  meta.description = "A cue sheet parser that accepts real-world files";
  passthru.readme = {
    category = "libraries";
    icon = "lucide/disc-3";
  };
} "mkdir $out"
