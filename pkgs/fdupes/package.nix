# A package in the scale-preview fixture. It is not real: it builds an empty
# folder, so the README can be drawn with 20 entries.
{ runCommand }:
runCommand "fdupes-2.4.0" {
  meta.description = "Finds duplicate files, and shows what each copy is worth deleting";
  passthru.readme = {
    category = "tools";
    icon = "lucide/copy";
  };
} "mkdir $out"
