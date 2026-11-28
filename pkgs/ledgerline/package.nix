# A package in the scale-preview fixture. It is not real: it builds an empty
# folder, so the README can be drawn with 20 entries.
{ runCommand }:
runCommand "ledgerline-0.3.0" {
  meta.description = "Plain-text accounting with a faster balance report";
  passthru.readme = {
    category = "tools";
    icon = "lucide/wallet";
  };
} "mkdir $out"
