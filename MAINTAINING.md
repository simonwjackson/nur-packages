# Maintaining

How a package is kept, and how a patch gets in, stays current, and leaves. A package of my own needs only `package.nix` (and a README.md for its usage); the rest of this page is about patched builds.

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
overlays/            nixpkgs overlays
pkgs/<package>/
  package.nix        the build
  README.md          its usage; for a patched build, also what each patch
                     does, its PR, and when it goes
  upstream.nix       patched builds: the pinned upstream commit and its hash
  series             patched builds: patch file names, in apply order
  *.patch            one patch per upstream PR, named after the change
scripts/             maintenance scripts; each runs directly (Nix shebang)
scripts/tests/       fixtures and expected output for update-readme and lint-readme
.github/assets/      the README's package icon and summary card, light and dark
.github/workflows/   check.yml: nix flake check on every push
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
| `update-readme [--stdout] [--date DATE]` | Rewrites the generated block of README.md. See below. |
| `lint-readme [--offline] [README]` | Checks README.md. See below. |
| `tests/run.sh [--update]` | Runs both README scripts on the fixtures in `scripts/tests` and compares with `expected/`. |

To move to a newer upstream: change `rev` and `hash` in `upstream.nix`, run `export-pr` for each patch in `series` order, then build and test.

## When a PR resolves

- **Merged:** delete the patch and its `series` line in one commit, with `Applied-Upstream: commit:<sha>` in the message. That trailer is what puts the patch in the README's "Already upstream" list.
- **Closed unmerged:** drop the patch, or keep it with `Reason: incompatible` and a link to the decision.
- **Series empty:** the package builds upstream as-is. Remove it when it's no longer worth keeping.

## The README

`scripts/update-readme` writes the README's two generated blocks, between the `AUTOGEN:HERO` and `AUTOGEN:PACKAGES` marker comments, and the summary card's SVGs. Run it after any change to a package, a patch or a PR, then commit README.md and `.github/assets/summary-*.svg` with that change. The rest of the README is written by hand.

It reads:

- each package's `version`, `meta.description` (the row's one line) and `meta.platforms`, from the flake's first system;
- each patch named in `series`, for its `Forwarded:` and `Reason:`;
- the state of each `Forwarded:` PR, from GitHub with `gh`;
- git history, for commits that delete a `pkgs/*/*.patch` and carry `Applied-Upstream:`;
- origin's URL, `LICENSE` and `.github/workflows/check.yml`, for the badges.

The hero is a summary card, `.github/assets/summary-light.svg` and `summary-dark.svg`, switched with `<picture>`: the package count, mine against patched, the platforms, one mark per change sent upstream (filled: merged, outlined: waiting, crossed: closed) and the upstream counts. Its text uses GitHub's own system font stack. Under it is one row of shields.io badges in one style: the flake check (when the workflow exists), the last commit and the license. Each is a live query about this repository.

A package lands in one group:

| Group, in page order | When |
|---|---|
| My packages | `passthru.readme.kind = "own"`, or no patches and none ever merged |
| Kept with my patches | it has patches, and none is temporary |
| On their way upstream | at least one patch has `Reason: temporary` |
| Merged upstream | no patches left, and at least one merged; the merged-patch history lists here too |

Empty groups are left out. Each row is a small picture and the name, the package's one line, then its metadata as inline-code pills (kind, version, patches, PRs, platforms), which wrap between pills on a phone. A group shows its first six rows in full (`SHOW_FIRST` in the script); the rest fold into a `<details>` labelled "N more:" with their names. A single leftover row is shown, not folded. "Using it" stays generic (`<package>`); usage that belongs to one package goes in that package's own README, which its row links to.

A package can set its row with one optional attribute in `package.nix`:

```nix
passthru.readme = {
  image = "https://github.com/user-attachments/assets/…"; # or a file name in the package folder
  alt = "What the picture shows";                        # needed with image
  kind = "own";                                          # My packages, whatever its patches
};
```

`kind` is needed only for one of my packages that carries patches, such as a local build fix, or that should stay in My packages after a patch merged.

Without `image`, the row shows the package icon from `.github/assets`.

`scripts/lint-readme` fails on an emoji in a heading, badges in more than one style, more than one alert, an image without alt text, `#gh-dark-mode-only` or `#gh-light-mode-only` (use `<picture>`), a checked-on date older than the latest update of any `Forwarded:` PR, and a generated block or summary card that differs from fresh `update-readme` output. `nix flake check` runs the offline rules; `.github/workflows/check.yml` runs `nix flake check` on every push. Run the full lint before you push.
