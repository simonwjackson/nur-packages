# Maintaining

How a patch gets in, stays current, and leaves.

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
  upstream.nix       the pinned upstream commit and its hash
  series             patch file names, one per line, in apply order
  *.patch            one patch per upstream PR, named after the change
  README.md          what each patch does, its PR, and when it goes
scripts/             maintenance scripts; each runs directly (Nix shebang)
scripts/tests/       fixtures and expected output for update-readme and lint-readme
.github/assets/      the README's package icon, light and dark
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

`scripts/update-readme` writes everything between the two marker comments in README.md: the progress line and the package cards. Run it after any change to a package, a patch or a PR, then commit README.md with that change. The rest of the README is written by hand.

It reads:

- each package's `meta.description` (the card's one line) and `meta.platforms`, from the flake's first system;
- each patch named in `series`, for its `Forwarded:` and `Reason:`;
- the state of each `Forwarded:` PR, from GitHub with `gh`;
- git history, for commits that delete a `pkgs/*/*.patch` and carry `Applied-Upstream:`.

A package lands in one group:

| Group | When |
|---|---|
| Waiting on upstream | at least one patch has `Reason: temporary` |
| Carried for good | it has patches, and none is temporary |
| Already upstream | its series is empty; the merged-patch history lists here too |

Empty groups are left out. "Using it" stays generic (`<package>`); usage that belongs to one package goes in that package's own README, which its card links to.

A package can give its card a picture with one optional attribute in `package.nix`:

```nix
passthru.readme = {
  image = "https://github.com/user-attachments/assets/…"; # or a file name in the package folder
  alt = "What the picture shows";                        # needed with image
};
```

Without `image`, the card shows the package icon from `.github/assets`.

`scripts/lint-readme` fails on an emoji in a heading, a badge, more than one alert, an image without alt text, a checked-on date older than the latest update of any `Forwarded:` PR, and a generated block that differs from fresh `update-readme` output. `nix flake check` runs the first four (`--offline`); run the full lint before you push.
