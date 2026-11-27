# nur-packages

Simon W. Jackson's personal [NUR](https://github.com/nix-community/NUR) package set.

Some packages carry patches that wait on upstream pull requests. Each such
package keeps its patches beside its Nix code, and its own README lists each
patch, its upstream PR and when the patch goes. Upstream projects are never
forked for these builds: the package applies the patches to a pinned upstream
commit at build time.

## Packages

| Package | Upstream | Patches | Platforms |
|---|---|---|---|
| [`sms-pc-port`](pkgs/sms-pc-port/README.md) | [chasem-dev/sms-pc-port](https://github.com/chasem-dev/sms-pc-port) | 3, waiting on upstream PRs | `x86_64-linux` |

## Game data

No package here contains game data. `sms-pc-port` builds the game engine only.
It reads the models, textures, levels, music and movies from a disc image that
you supply from your own copy of the game.

## Use

Build or run a package:

```sh
nix build github:simonwjackson/nur-packages#sms-pc-port
nix run github:simonwjackson/nur-packages#sms-pc-port -- /path/to/your/disc.iso
nix run github:simonwjackson/nur-packages#sms-pc-port -- --help
```

From a clone, without flakes:

```sh
nix-build --arg pkgs 'import <nixpkgs> {}' -A sms-pc-port
```

As a flake input:

```nix
{
  inputs.nur-packages.url = "github:simonwjackson/nur-packages";
  inputs.nur-packages.inputs.nixpkgs.follows = "nixpkgs";

  outputs = { nixpkgs, nur-packages, ... }: {
    # The package:
    #   nur-packages.packages.x86_64-linux.sms-pc-port
    # Or every package of this repository in your own nixpkgs:
    #   nixpkgs.overlays = [ nur-packages.overlays.default ];
  };
}
```

Only the patches, in apply order, for your own build of the same upstream:

```nix
somePackage.overrideAttrs (old: {
  patches = (old.patches or [ ]) ++ nur-packages.lib.patches.sms-pc-port;
})
```

`lib.patches.<package>` is the list of patch files in the order of that
package's `series` file. The patches apply to the upstream commit pinned in
`pkgs/<package>/upstream.nix`; another commit may need a refresh.

## Layout

```
default.nix          the package set NUR imports; takes { pkgs }
flake.nix            packages, lib.patches and overlays.default
overlays/            nixpkgs overlays
pkgs/<package>/      one folder per package:
  package.nix          the build
  upstream.nix         the pinned upstream commit and its hash
  series               the patches, one file name per line, in apply order
  *.patch              one patch per upstream PR, named after the change
  README.md            the status of each patch and the exit rule
scripts/             maintenance scripts (Nix shebangs; run them directly)
```

## Patch maintenance

Each patch is one upstream PR, squashed, made with `git format-patch`. It
keeps the PR's author and its trailers, and adds
[DEP-3](https://dep-team.pages.debian.net/deps/dep3/) fields in the trailer
block:

- `Forwarded:` the upstream PR URL
- `Reason: temporary` (the patch goes when the PR merges), `build-only` or
  `incompatible`
- `Last-Update:` the date of the last refresh that changed the patch
- `Applied-Upstream:` once merged, in the commit that deletes the patch

The scripts:

| Script | What it does |
|---|---|
| `scripts/export-pr PACKAGE PR` | Makes or refreshes `pkgs/PACKAGE/<PR branch>.patch` from the PR, on top of the patches before it in `series`, and checks that the later patches still apply. |
| `scripts/push-ci [PACKAGE]` | Applies the series to the pinned upstream commit and pushes the result to the `ci/combined` branch of your fork of upstream, then starts the fork's build workflow there. `ci/combined` is rebuilt on each run. |
| `scripts/check-merged [--since DATE] [--limit N]` | Lists your merged PRs on GitHub and reports each patch whose `Forwarded:` PR has merged. Exits 1 when there is one. |

To refresh onto a new upstream commit, move `rev` and `hash` in
`upstream.nix`, run `export-pr` for each patch in `series` order, then build
and test.

## Issues

Issues and discussions are off. Report bugs in a package to its upstream
project. Report a bug in one of the patches on its upstream PR.

## License

The Nix code and scripts in this repository are under the [MIT License](LICENSE).
Each package's upstream source keeps its own license, given in its
`meta.license`. The patches are contributions to their upstream projects, under
those projects' licenses.
