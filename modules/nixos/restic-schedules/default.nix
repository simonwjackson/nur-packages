# A NixOS module in the scale-preview fixture. It is not real: it declares
# one option and does nothing with it.
{ lib, ... }:
{
  options.services.restic-schedules.enable = lib.mkEnableOption "restic backups on a timer";
}
