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
  <img alt="packages: 19" src="https://img.shields.io/badge/packages-19-555?style=flat-square&amp;color=555">
  <img alt="NixOS modules: 1" src="https://img.shields.io/badge/NixOS_modules-1-555?style=flat-square&amp;color=555">
  <a href="https://github.com/simonwjackson/nur-packages/actions/workflows/check.yml"><img alt="flake check status" src="https://img.shields.io/github/actions/workflow/status/simonwjackson/nur-packages/check.yml?branch=main&amp;label=flake%20check&amp;style=flat-square&amp;color=555"></a>
  <a href="LICENSE"><img alt="license: MIT" src="https://img.shields.io/badge/license-MIT-555?style=flat-square&amp;color=555"></a>
</p>

<p align="center"><sub>New: <a href="pkgs/qrsnip">qrsnip</a> · <a href="pkgs/lanternd">lanternd</a> · <a href="modules/nixos/restic-schedules">restic-schedules</a></sub></p>

<!-- AUTOGEN:HERO END -->

<p align="center"><a href="#packages">Packages</a> · <a href="USING.md">Using it</a> · <a href="MAINTAINING.md">Maintaining</a> · <a href="https://github.com/nix-community/NUR">NUR</a></p>

---

A few packages carry changes of mine waiting to land upstream; those are marked <sub>patched</sub>.

<!-- AUTOGEN:PACKAGES START (scripts/update-readme writes this block) -->

### <a name="packages"></a><picture><source media="(prefers-color-scheme: dark)" srcset=".github/icons/lucide/app-window-dark.svg"><img src=".github/icons/lucide/app-window-light.svg" width="20" align="absmiddle" alt="app window icon"></picture> Applications

- <picture><source media="(prefers-color-scheme: dark)" srcset=".github/icons/simple-icons/mpv-dark.svg"><img src=".github/icons/simple-icons/mpv-light.svg" width="18" align="absmiddle" alt="mpv logo"></picture> **[mpv-simon](pkgs/mpv-simon)**<br>mpv with an OSC that hides the title bar.<br><sub>patched</sub>
- <picture><source media="(prefers-color-scheme: dark)" srcset=".github/icons/lucide/network-dark.svg"><img src=".github/icons/lucide/network-light.svg" width="18" align="absmiddle" alt="network icon"></picture> **[netpeek](pkgs/netpeek)**<br>Who's on your network, live.<br><sub>patched · 1 PR open</sub>
- <picture><source media="(prefers-color-scheme: dark)" srcset=".github/icons/lucide/scan-dark.svg"><img src=".github/icons/lucide/scan-light.svg" width="18" align="absmiddle" alt="scan icon"></picture> **[scanrs](pkgs/scanrs)**<br>A scanner frontend, with duplex fixed.<br><sub>patched · 1 PR open</sub>
- <picture><source media="(prefers-color-scheme: dark)" srcset=".github/icons/simple-icons/suckless-dark.svg"><img src=".github/icons/simple-icons/suckless-light.svg" width="18" align="absmiddle" alt="suckless logo"></picture> **[st](pkgs/st)**<br>The suckless terminal, with my config and scrollback.<br><sub>patched</sub>

### <picture><source media="(prefers-color-scheme: dark)" srcset=".github/icons/lucide/terminal-dark.svg"><img src=".github/icons/lucide/terminal-light.svg" width="20" align="absmiddle" alt="terminal icon"></picture> Command-line tools

- <picture><source media="(prefers-color-scheme: dark)" srcset=".github/icons/lucide/link-dark.svg"><img src=".github/icons/lucide/link-light.svg" width="18" align="absmiddle" alt="link icon"></picture> **[dotlink](pkgs/dotlink)**<br>Symlinks dotfiles from one tree, and tells you what it would change first.
- <picture><source media="(prefers-color-scheme: dark)" srcset=".github/icons/lucide/copy-dark.svg"><img src=".github/icons/lucide/copy-light.svg" width="18" align="absmiddle" alt="copy icon"></picture> **[fdupes](pkgs/fdupes)**<br>Finds duplicate files, and shows what each copy is worth deleting.
- <picture><source media="(prefers-color-scheme: dark)" srcset=".github/icons/lucide/wallet-dark.svg"><img src=".github/icons/lucide/wallet-light.svg" width="18" align="absmiddle" alt="wallet icon"></picture> **[ledgerline](pkgs/ledgerline)**<br>Plain-text accounting with a faster balance report.<br><sub>patched · 2 PRs open</sub>
- <picture><source media="(prefers-color-scheme: dark)" srcset=".github/icons/lucide/timer-dark.svg"><img src=".github/icons/lucide/timer-light.svg" width="18" align="absmiddle" alt="timer icon"></picture> **[pomo](pkgs/pomo)**<br>A pomodoro timer in your status bar.
- <picture><source media="(prefers-color-scheme: dark)" srcset=".github/icons/lucide/qr-code-dark.svg"><img src=".github/icons/lucide/qr-code-light.svg" width="18" align="absmiddle" alt="qr code icon"></picture> **[qrsnip](pkgs/qrsnip)**<br>Select part of the screen, get the QR code's text.

### <picture><source media="(prefers-color-scheme: dark)" srcset=".github/icons/lucide/monitor-dark.svg"><img src=".github/icons/lucide/monitor-light.svg" width="20" align="absmiddle" alt="monitor icon"></picture> Desktop and Wayland

- <picture><source media="(prefers-color-scheme: dark)" srcset=".github/icons/lucide/bell-off-dark.svg"><img src=".github/icons/lucide/bell-off-light.svg" width="18" align="absmiddle" alt="bell off icon"></picture> **[hush](pkgs/hush)**<br>Mutes notifications while you're presenting.
- <picture><source media="(prefers-color-scheme: dark)" srcset=".github/icons/lucide/moon-dark.svg"><img src=".github/icons/lucide/moon-light.svg" width="18" align="absmiddle" alt="moon icon"></picture> **[lanternd](pkgs/lanternd)**<br>Dims the screen when the room goes dark.
- <picture><source media="(prefers-color-scheme: dark)" srcset=".github/icons/lucide/monitor-smartphone-dark.svg"><img src=".github/icons/lucide/monitor-smartphone-light.svg" width="18" align="absmiddle" alt="monitor smartphone icon"></picture> **[wayvnc-headless](pkgs/wayvnc-headless)**<br>VNC into a headless Wayland session.<br><sub>patched · 1 PR open</sub>
- <picture><source media="(prefers-color-scheme: dark)" srcset=".github/icons/lucide/sun-dark.svg"><img src=".github/icons/lucide/sun-light.svg" width="18" align="absmiddle" alt="sun icon"></picture> **[wlsunset](pkgs/wlsunset)**<br>Day and night gamma for Wayland.<br><sub>patched</sub>
- <picture><source media="(prefers-color-scheme: dark)" srcset=".github/icons/lucide/external-link-dark.svg"><img src=".github/icons/lucide/external-link-light.svg" width="18" align="absmiddle" alt="external link icon"></picture> **[xdg-open-rules](pkgs/xdg-open-rules)**<br>Opens each kind of link with the program you choose.

### <picture><source media="(prefers-color-scheme: dark)" srcset=".github/icons/lucide/gamepad-2-dark.svg"><img src=".github/icons/lucide/gamepad-2-light.svg" width="20" align="absmiddle" alt="gamepad 2 icon"></picture> Games

- <picture><source media="(prefers-color-scheme: dark)" srcset=".github/icons/lucide/gamepad-dark.svg"><img src=".github/icons/lucide/gamepad-light.svg" width="18" align="absmiddle" alt="gamepad icon"></picture> **[sms-pc-port](pkgs/sms-pc-port)**<br>Super Mario Sunshine, native, filling any window and docking the HUD to the edges. Bring your own disc.<br><sub>patched · 3 PRs open</sub>

### <picture><source media="(prefers-color-scheme: dark)" srcset=".github/icons/lucide/library-dark.svg"><img src=".github/icons/lucide/library-light.svg" width="20" align="absmiddle" alt="library icon"></picture> Libraries

- <picture><source media="(prefers-color-scheme: dark)" srcset=".github/icons/lucide/disc-3-dark.svg"><img src=".github/icons/lucide/disc-3-light.svg" width="18" align="absmiddle" alt="disc 3 icon"></picture> **[libcue](pkgs/libcue)**<br>A cue sheet parser that accepts real-world files.<br><sub>patched · 1 PR open</sub>
- <picture><source media="(prefers-color-scheme: dark)" srcset=".github/icons/lucide/braces-dark.svg"><img src=".github/icons/lucide/braces-light.svg" width="18" align="absmiddle" alt="braces icon"></picture> **[libtinyjson](pkgs/libtinyjson)**<br>A small JSON parser in C. One header, no allocations.
- <picture><source media="(prefers-color-scheme: dark)" srcset=".github/icons/lucide/package-dark.svg"><img src=".github/icons/lucide/package-light.svg" width="18" align="absmiddle" alt="package icon"></picture> **[zstd-seek](pkgs/zstd-seek)**<br>Seekable zstd archives: read any range without unpacking the rest.

### <picture><source media="(prefers-color-scheme: dark)" srcset=".github/icons/lucide/type-dark.svg"><img src=".github/icons/lucide/type-light.svg" width="20" align="absmiddle" alt="type icon"></picture> Fonts

- <picture><source media="(prefers-color-scheme: dark)" srcset=".github/icons/lucide/type-dark.svg"><img src=".github/icons/lucide/type-light.svg" width="18" align="absmiddle" alt="type icon"></picture> **[iosevka-term-simon](pkgs/iosevka-term-simon)**<br>Iosevka, narrowed and tuned for terminals.

### <picture><source media="(prefers-color-scheme: dark)" srcset=".github/icons/lucide/settings-2-dark.svg"><img src=".github/icons/lucide/settings-2-light.svg" width="20" align="absmiddle" alt="settings 2 icon"></picture> NixOS modules

- <picture><source media="(prefers-color-scheme: dark)" srcset=".github/icons/lucide/archive-dark.svg"><img src=".github/icons/lucide/archive-light.svg" width="18" align="absmiddle" alt="archive icon"></picture> **[restic-schedules](modules/nixos/restic-schedules)**<br>Restic backups on a timer, with an alert when one fails.

<!-- AUTOGEN:PACKAGES END -->

---

```sh
nix run github:simonwjackson/nur-packages#<package>
```

<sub>"Patched" means upstream at a pinned commit plus my changes, not a fork; each change leaves once upstream merges it. [How that works](MAINTAINING.md) · [MIT](LICENSE)</sub>
