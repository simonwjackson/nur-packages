# Using it

Run a program without installing it:

```sh
nix run github:simonwjackson/nur-packages#<package>
```

Or add the collection to a flake:

```nix
inputs.nur-packages.url = "github:simonwjackson/nur-packages";
inputs.nur-packages.inputs.nixpkgs.follows = "nixpkgs";
# then: nur-packages.packages.${system}.<package>
```

Usage that's specific to one package is on its page, linked from its name in the [README](README.md).

## As an overlay

Adds every package here to `pkgs`:

```nix
nixpkgs.overlays = [ nur-packages.overlays.default ];
```

## Through NUR

Once this collection is listed in [NUR](https://github.com/nix-community/NUR):

```nix
pkgs.nur.repos.simonwjackson.<package>
```

## Without flakes

From a clone:

```sh
nix-build --arg pkgs 'import <nixpkgs> {}' -A <package>
```

## Only the patches

A patched build's patches, in order, for your own build of the same upstream commit:

```nix
<package>.overrideAttrs (old: {
  patches = (old.patches or [ ]) ++ nur-packages.lib.patches.<package>;
})
```

They apply to the commit pinned in `pkgs/<package>/upstream.nix`. Another commit may need a refresh.

## Bugs

Issues are off on purpose; bugs go to the project they belong to. A bug in one of my patches goes on its pull request.
