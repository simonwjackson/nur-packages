# A package in the scale-preview fixture. It is not real: it builds an empty
# folder, so the README can be drawn with 20 entries.
{ runCommand }:
runCommand "libtinyjson-0.9.1" {
  meta.description = "A small JSON parser in C. One header, no allocations";
  passthru.readme = {
    category = "libraries";
    icon = "lucide/braces";
  };
} "mkdir $out"
