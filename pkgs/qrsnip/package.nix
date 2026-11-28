# A package in the scale-preview fixture. It is not real: it builds an empty
# folder, so the README can be drawn with 20 entries.
{ runCommand }:
runCommand "qrsnip-2.0.0" {
  meta.description = "Select part of the screen, get the QR code's text";
  passthru.readme = {
    category = "tools";
    icon = "lucide/qr-code";
  };
} "mkdir $out"
