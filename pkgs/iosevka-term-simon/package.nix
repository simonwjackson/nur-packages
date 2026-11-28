# A package in the scale-preview fixture. It is not real: it builds an empty
# folder, so the README can be drawn with 20 entries.
{ runCommand }:
runCommand "iosevka-term-simon-33.2.1" {
  meta.description = "Iosevka, narrowed and tuned for terminals";
  passthru.readme = {
    category = "fonts";
  };
} "mkdir $out"
