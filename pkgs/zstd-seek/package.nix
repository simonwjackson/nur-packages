# A package in the scale-preview fixture. It is not real: it builds an empty
# folder, so the README can be drawn with 20 entries.
{ runCommand }:
runCommand "zstd-seek-0.2.1" {
  meta.description = "Seekable zstd archives: read any range without unpacking the rest";
  passthru.readme = {
    category = "libraries";
    icon = "lucide/package";
  };
} "mkdir $out"
