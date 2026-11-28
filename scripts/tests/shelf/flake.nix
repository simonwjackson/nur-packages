# A collection for scripts/tests/run.sh: fake derivations (no nixpkgs, no
# build), one for each case the README has to draw, and a module, a Home
# Manager module and an overlay.
{
  outputs =
    { self }:
    let
      drv = name: attrs: { type = "derivation"; inherit name; } // attrs;
    in
    {
      legacyPackages.x86_64-linux = {
        lib = { };
        overlays = { };
        waiting-one = drv "waiting-one" {
          meta.description = "One patch, one open pull request";
          readme = {
            category = "games";
            icon = "lucide/gamepad";
          };
        };
        mixed = drv "mixed" {
          meta.description = "Every state at once, with a long description that wraps onto more lines than a phone has room for, and averyveryverylongidentifierwithnobreakpointsthatkeepsgoingandgoing_with_under_scores <and> *stars*";
          readme.category = "tools";
        };
        carried = drv "carried" {
          meta.description = "Patches that stay by design.";
          readme.category = "applications";
        };
        plain = drv "plain" {
          meta.description = "Every patch merged; builds upstream as-is";
          readme.category = "libraries";
        };
        bare = drv "bare" {
          meta.description = "B";
          readme.category = "fonts";
        };
        mine = drv "mine" {
          meta.description = "a tool I wrote; it lives here";
          readme.category = "desktop";
        };
        mine-patched = drv "mine-patched" {
          meta.description = "Someone else's program that I package, with a local build fix";
          readme.category = "tools";
        };
      };
      nixosModules = {
        default = self.nixosModules.backup;
        backup = { ... }: { };
      };
      homeModules.dots = { ... }: { };
      overlays = {
        default = _final: _prev: { };
        extra = _final: _prev: { };
      };
    };
}
