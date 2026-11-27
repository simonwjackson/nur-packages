<div align="center">

# nur-packages

Things I package and use: my own, and other people's projects with my changes.

<!-- AUTOGEN:HERO START (scripts/update-readme writes this block) -->

<p><picture>
<source media="(prefers-color-scheme: dark)" srcset=".github/assets/summary-dark.svg">
<img width="300" alt="1 package: 0 mine · 1 patched · x86_64-linux; 3 changes sent upstream, 0 merged · 3 waiting." src=".github/assets/summary-light.svg">
</picture></p>

[![flake check](https://img.shields.io/github/actions/workflow/status/simonwjackson/nur-packages/check.yml?branch=main&label=flake%20check&style=flat-square&labelColor=424a53)](https://github.com/simonwjackson/nur-packages/actions/workflows/check.yml)
[![last commit](https://img.shields.io/github/last-commit/simonwjackson/nur-packages?label=last%20commit&style=flat-square&labelColor=424a53&color=6e7781)](https://github.com/simonwjackson/nur-packages/commits)
[![license](https://img.shields.io/github/license/simonwjackson/nur-packages?style=flat-square&labelColor=424a53&color=6e7781)](LICENSE)

<!-- AUTOGEN:HERO END -->

[Packages](#packages) · [Using it](#using-it) · [Maintaining](MAINTAINING.md)

</div>

## Packages

Patched builds aren't forks. Each is upstream at a pinned commit with my patches on top, and a patch leaves when upstream merges it. No copyrighted assets; anything that needs them, you supply.

<!-- AUTOGEN:PACKAGES START (scripts/update-readme writes this block) -->

<sub>Pull requests checked 2026-11-27.</sub>

### On their way upstream

<a href="pkgs/sms-pc-port"><img height="28" alt="Delfino Plaza filling a 32:9 window" src="https://github.com/user-attachments/assets/a182ba80-b8ec-4563-a531-9ec95ab55336"></a>&nbsp; **[sms-pc-port](pkgs/sms-pc-port)**<br>
Native PC port of Super Mario Sunshine, patched to fill any window and start in your latest save<br>
`patched` `2026.11.22` `3 patches` `waiting on` [`#418`](https://github.com/chasem-dev/sms-pc-port/pull/418) [`#419`](https://github.com/chasem-dev/sms-pc-port/pull/419) [`#420`](https://github.com/chasem-dev/sms-pc-port/pull/420) `x86_64‑linux`

<!-- AUTOGEN:PACKAGES END -->

## Using it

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

Usage that's specific to one package is on its page, linked from its card.

<details>
<summary>As an overlay, through NUR, without flakes, or only the patches</summary>

<br>

As a nixpkgs overlay, which adds every package here to `pkgs`:

```nix
nixpkgs.overlays = [ nur-packages.overlays.default ];
```

Through [NUR](https://github.com/nix-community/NUR), once this collection is listed there:

```nix
pkgs.nur.repos.simonwjackson.<package>
```

From a clone, without flakes:

```sh
nix-build --arg pkgs 'import <nixpkgs> {}' -A <package>
```

Only a patched build's patches, in order, for your own build of the same upstream commit:

```nix
<package>.overrideAttrs (old: {
  patches = (old.patches or [ ]) ++ nur-packages.lib.patches.<package>;
})
```

They apply to the commit pinned in `pkgs/<package>/upstream.nix`. Another commit may need a refresh.

</details>

Issues are off on purpose; bugs go to the project they belong to. A bug in one of my patches goes on its pull request.

---

<sub>[Maintaining](MAINTAINING.md) · [MIT](LICENSE) for the Nix code; each package keeps its upstream's license</sub>
