<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset=".github/assets/hero-dark.svg">
    <img alt="One box per package on a shelf, coloured by category; patched packages have a notch" src=".github/assets/hero-light.svg" width="100%">
  </picture>
</p>

<h1 align="center">nur-packages</h1>

<p align="center">Packages, modules and fonts I use, built with Nix.</p>

<!-- AUTOGEN:HERO START (scripts/update-readme writes this block) -->

<p align="center">
  <img alt="packages: 1" src="https://img.shields.io/badge/packages-1-555?style=flat-square&amp;color=555">
  <a href="https://github.com/simonwjackson/nur-packages/actions/workflows/check.yml"><img alt="flake check status" src="https://img.shields.io/github/actions/workflow/status/simonwjackson/nur-packages/check.yml?branch=main&amp;label=flake%20check&amp;style=flat-square&amp;color=555"></a>
  <a href="LICENSE"><img alt="license: MIT" src="https://img.shields.io/badge/license-MIT-555?style=flat-square&amp;color=555"></a>
</p>

<!-- AUTOGEN:HERO END -->

<p align="center"><a href="#packages">Packages</a> · <a href="USING.md">Using it</a> · <a href="MAINTAINING.md">Maintaining</a> · <a href="https://github.com/nix-community/NUR">NUR</a></p>

---

A few packages carry changes of mine waiting to land upstream; those are marked <sub>patched</sub>.

<!-- AUTOGEN:PACKAGES START (scripts/update-readme writes this block) -->

### <a name="packages"></a><picture><source media="(prefers-color-scheme: dark)" srcset=".github/icons/lucide/gamepad-2-dark.svg"><img src=".github/icons/lucide/gamepad-2-light.svg" width="20" align="absmiddle" alt="gamepad 2 icon"></picture> Games

- <picture><source media="(prefers-color-scheme: dark)" srcset=".github/icons/lucide/gamepad-dark.svg"><img src=".github/icons/lucide/gamepad-light.svg" width="18" align="absmiddle" alt="gamepad icon"></picture> **[sms-pc-port](pkgs/sms-pc-port)**<br>Super Mario Sunshine, native, filling any window and docking the HUD to the edges. Bring your own disc.<br><sub>patched · 3 PRs open</sub>

<!-- AUTOGEN:PACKAGES END -->

---

```sh
nix run github:simonwjackson/nur-packages#<package>
```

<sub>"Patched" means upstream at a pinned commit plus my changes, not a fork; each change leaves once upstream merges it. [How that works](MAINTAINING.md) · [MIT](LICENSE)</sub>
