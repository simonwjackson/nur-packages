# Maintaining

How a package is kept, and how a patch gets in, stays current, and leaves. A package of my own needs only `package.nix` (and a README.md for its usage); most of this page is about patched builds. [The README](#the-readme) covers what each package declares for the top-level README.

```mermaid
flowchart TD
    pr([Open an upstream PR]) --> export[scripts/export-pr<br>PR → patch, added to series]
    export --> build[Build and run the package]
    build --> wait{PR merged?}
    wait -- not yet --> refresh[Upstream moved:<br>bump the pin, re-export in series order]
    refresh --> build
    wait -- merged --> drop[Delete the patch and its series line]
    wait -- closed --> decide[Drop it, or keep it<br>marked incompatible]
```

## Layout

```
default.nix          the package set NUR imports; takes { pkgs }
flake.nix            packages, lib.patches and overlays.default
overlays/            nixpkgs overlays; overlays/<name>/readme.nix for one the
                     README lists
modules/nixos/<name>/ a NixOS module, with readme.nix (none yet)
modules/home/<name>/  a Home Manager module, with readme.nix (none yet)
pkgs/<package>/
  package.nix        the build, and passthru.readme
  README.md          its usage; for a patched build, also what each patch
                     does, its PR, and when it goes
  upstream.nix       patched builds: the pinned upstream commit and its hash
  series             patched builds: patch file names, in apply order
  *.patch            one patch per upstream PR, named after the change
scripts/             maintenance scripts; each runs directly (Nix shebang)
scripts/tests/       fixtures and expected output for update-readme and lint-readme
.github/assets/      the README's hero picture, light and dark (update-readme draws it)
.github/icons/       the README's icons, light and dark, and their licences
.github/workflows/   check.yml: nix flake check on every push
USING.md             how to use the collection; the README links to it
```

## A patch

Each patch is one upstream PR, squashed, made with `git format-patch`. It keeps the PR's author and trailers, and adds [DEP-3](https://dep-team.pages.debian.net/deps/dep3/) fields to the trailer block:

| Field | Meaning |
|---|---|
| `Forwarded:` | The upstream PR |
| `Reason:` | `temporary` goes when the PR merges · `build-only` · `incompatible` stays by design |
| `Last-Update:` | Date of the last refresh that changed the patch |
| `Applied-Upstream:` | Written once merged, in the commit that deletes the patch |

## Scripts

| Script | Does |
|---|---|
| `export-pr PACKAGE PR` | Makes or refreshes the PR's patch on top of the patches before it in `series`, then checks the later ones still apply. |
| `push-ci [PACKAGE]` | Applies the series to the pinned commit and pushes it to `ci/combined` on my fork of upstream. |
| `check-merged [--since DATE] [--limit N]` | Reports each patch whose PR has merged. Exits 1 when there is one. |
| `update-readme [--stdout]` | Rewrites the generated blocks of README.md and draws the hero picture. See below. |
| `add-icon SET/NAME...` | Copies a Lucide or Simple Icons icon into `.github/icons`, light and dark. See below. |
| `lint-readme [--offline] [README]` | Checks README.md. See below. |
| `tests/run.sh [--update]` | Runs both README scripts on the fixtures in `scripts/tests` and compares with `expected/`. |

To move to a newer upstream: change `rev` and `hash` in `upstream.nix`, run `export-pr` for each patch in `series` order, then build and test.

## When a PR resolves

- **Merged:** delete the patch and its `series` line in one commit, with `Applied-Upstream: commit:<sha>` in the message.
- **Closed unmerged:** drop the patch, or keep it with `Reason: incompatible` and a link to the decision.
- **Series empty:** the package builds upstream as-is. Remove it when it's no longer worth keeping.

## The README

The README has a hero, one line about patched packages, a section per category, the run command and a footer. `scripts/update-readme` writes two generated blocks, between the `AUTOGEN:HERO` and `AUTOGEN:PACKAGES` marker comments, and draws the hero picture, `.github/assets/hero-light.svg` and `hero-dark.svg`. Run it after any change to a package, a patch or a PR, then commit README.md and the hero picture with that change. The rest of the README is written by hand.

### What a package declares

Each package says where it goes in its own `package.nix`:

```nix
passthru.readme = {
  category = "games";       # needed: its section
  icon = "lucide/gamepad";  # optional: lucide/NAME or simple-icons/NAME
};
```

| `category` | Section |
|---|---|
| `applications` | Applications |
| `tools` | Command-line tools |
| `desktop` | Desktop and Wayland |
| `games` | Games |
| `libraries` | Libraries |
| `fonts` | Fonts |

Without `icon`, the entry shows its section's icon. Its line is `meta.description`, written as a sentence that reads on its own; the README adds a full stop when it has none. The README never shows a screenshot or an uploaded image; a picture belongs on the package's own page.

A NixOS module in `nixosModules`, a Home Manager module in `homeModules` or `homeManagerModules`, and an overlay other than `default` each get an entry in their own section. A module or an overlay has no `meta`, so it declares its line in `readme.nix` in its folder (`modules/nixos/<name>`, `modules/home/<name>` or `overlays/<name>`):

```nix
{
  description = "Restic backups on a timer, with an alert when one fails";
  icon = "lucide/archive";  # optional
}
```

### What update-readme writes

It reads:

- each package's `meta.description`, `meta.position` (for its folder) and `passthru.readme`, from the flake's first system, and each module's or overlay's `readme.nix`;
- each patch named in `series`, for its `Forwarded:` field, and the state of each `Forwarded:` PR, from GitHub with `gh`;
- git history, for when each entry's folder was added;
- origin's URL, `LICENSE` and `.github/workflows/check.yml`, for the badges.

The hero block is one row of flat-square shields.io badges in one grey: the package count and the NixOS module count (when there are any), which it writes as static numbers, the flake check's live status from `check.yml`, and the license from the first line of `LICENSE`. Under them, a "New:" line names up to three entries whose folder was added in the 90 days before the latest commit, newest first. Entries that came with the collection's first package never count as new, and the line is left out when no entry is new.

The packages block has a `###` heading with an icon for each section that has entries, in the order of the table above, then NixOS modules, Home Manager modules and Overlays. Under each heading is a tight list, one item per entry, in name order: the icon, the name linked to its folder, the description on the next line, and, for a package with patches, `patched` or `patched · N PRs open` on a third line in `<sub>`. N counts the open GitHub pull requests its patches name. Each item is one source line: a blank line between items would make GitHub draw the list loose.

The hero picture is one box per entry on a shelf, in page order, coloured by section; a patched package's box has a notch. A box's size comes from its name, so it stays the same as other entries come and go. A long collection gets more shelves. The picture holds shapes only, no text.

### Icons

Every icon is an SVG in `.github/icons`, one file for light and one for dark, switched with `<picture>`. Nothing loads from a CDN. `scripts/add-icon lucide/NAME` or `scripts/add-icon simple-icons/NAME` copies one from a pinned release of [Lucide](https://lucide.dev/icons/) (ISC) or [Simple Icons](https://simpleicons.org/) (CC0-1.0) and recolours it to GitHub's text colour for each theme; commit both files. `update-readme` stops and names the command when an entry's icon is missing. `.github/icons/README.md` lists the sources, versions and licences.

### The lint

`scripts/lint-readme` fails on:

- anything in the hero but the illustration, the title, text, badges and links (the hero runs from the top to the first `---`);
- an image used as text: a badge outside the hero, or a local SVG that draws text;
- an image without alt text;
- a light or dark image (`-light.` or `-dark.` in its file name) outside a `<picture>` with a `(prefers-color-scheme: dark)` source, and any `#gh-dark-mode-only` or `#gh-light-mode-only`;
- an emoji in a heading, badges in more than one style, and more than one alert;
- generated blocks or a hero picture that differ from fresh `update-readme` output.

`nix flake check` runs every rule but the last, which needs GitHub and nix; `.github/workflows/check.yml` runs `nix flake check` on every push. Run the full lint before you push.
