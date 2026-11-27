# A collection for scripts/tests/run.sh: fake derivations (no nixpkgs, no
# build), one for each case the shelf has to draw.
{
  outputs =
    { self }:
    let
      drv = name: attrs: { type = "derivation"; inherit name; } // attrs;
      linux = [
        "aarch64-linux" "armv6l-linux" "armv7l-linux" "i686-linux" "loongarch64-linux" "m68k-linux"
        "microblaze-linux" "mips-linux" "mips64-linux" "powerpc64-linux" "riscv64-linux" "x86_64-linux"
      ];
    in
    {
      legacyPackages.x86_64-linux = {
        lib = { };
        overlays = { };
        waiting-one = drv "waiting-one" {
          version = "0-unstable-2025-12-30";
          meta = {
            description = "One patch, one open pull request";
            platforms = [ "x86_64-linux" ];
          };
          readme = {
            image = "https://github.com/user-attachments/assets/a182ba80-b8ec-4563-a531-9ec95ab55336";
            alt = "A wide screenshot";
          };
        };
        mixed = drv "mixed" {
          meta = {
            description = "Every state at once, with a long description that wraps onto more lines than the card has room for, and averyveryverylongidentifierwithnobreakpointsthatkeepsgoingandgoing_with_under_scores <and> *stars*";
            platforms = linux;
          };
        };
        carried = drv "carried" {
          meta = {
            description = "Patches that stay by design";
            platforms = [ "x86_64-linux" "aarch64-linux" "x86_64-darwin" ];
          };
        };
        plain = drv "plain" {
          meta = {
            description = "Every patch merged; builds upstream as-is";
            platforms = [ "x86_64-linux" ];
          };
        };
        bare = drv "bare" { };
        mine = drv "mine" {
          version = "1.4.0";
          meta = {
            description = "A tool I wrote; it lives here";
            platforms = [ "x86_64-linux" "aarch64-linux" ];
          };
        };
        mine-patched = drv "mine-patched" {
          version = "2.0.1";
          meta = {
            description = "Someone else's program that I package, with a local build fix";
            platforms = [ "x86_64-linux" ];
          };
          readme.kind = "own";
        };
      };
    };
}
