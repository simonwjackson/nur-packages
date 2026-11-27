# sms-pc-port

Super Mario Sunshine running natively, from [chasem-dev/sms-pc-port](https://github.com/chasem-dev/sms-pc-port), with three changes I've sent upstream and use while they wait.

| Upstream today | With these patches |
|:---:|:---:|
| <img width="400" alt="Delfino Plaza at 32:9 with black bars filling half the window" src="https://github.com/user-attachments/assets/6189bd64-d9d5-42db-8b67-c77839e4453f"> | <img width="400" alt="Delfino Plaza filling the same 32:9 window" src="https://github.com/user-attachments/assets/a182ba80-b8ec-4563-a531-9ec95ab55336"> |

<sub>Delfino Plaza in a 5120×1440 window, same frame.</sub>

```sh
nix run github:simonwjackson/nur-packages#sms-pc-port -- /path/to/your/disc.iso
```

Bring your own disc: the build is the engine only. `sms --help` lists every option.

## What the patches add

Everything is off by default. With nothing turned on, the game looks and plays exactly like upstream.

### Fill any window · [#419](https://github.com/chasem-dev/sms-pc-port/pull/419)

<img align="right" width="180" alt="Portrait window with counters at the top, the radar under health and FLUDD at the bottom right" src="https://github.com/user-attachments/assets/d4bf19f3-2945-4f78-93e7-ffa4edcf2253">

**Settings → Display → Screen Format → Window** fills tall and ultrawide windows with more of the world, and refits as you resize. **HUD Position → Screen edges** moves the counters, radar and FLUDD gauge to the corners of whatever shape you're playing in.

<br clear="right">

### Start where you left off · [#420](https://github.com/chasem-dev/sms-pc-port/pull/420)

**Settings → Gameplay → Start in latest save** skips the title and file screens and loads your newest save. It only reads the memory card; it never writes to it.

### One-launch flags and an FPS counter · [#418](https://github.com/chasem-dev/sms-pc-port/pull/418)

Any setting can be overridden for a single run, without touching your saved settings:

```sh
sms --widescreen=window --fps_counter=on /path/to/your/disc.iso
```

## Status

| Patch | Pull request | State |
|---|---|---|
| [`startup-flags-fps-counter`](startup-flags-fps-counter.patch) | [#418](https://github.com/chasem-dev/sms-pc-port/pull/418) | Open |
| [`start-in-latest-save`](start-in-latest-save.patch) | [#420](https://github.com/chasem-dev/sms-pc-port/pull/420) | Open |
| [`window-screen-format`](window-screen-format.patch) | [#419](https://github.com/chasem-dev/sms-pc-port/pull/419) | Open |

<sub>Checked 2026-11-27. Applied in [`series`](series) order onto upstream [`62c83558`](https://github.com/chasem-dev/sms-pc-port/commit/62c83558b22fe6d131e34c421ee8961838a424ed); the result matches merging the three PR heads (`68ee749`, `178e677`, `95d8c40`). Each patch leaves when its PR merges.</sub>

<details>
<summary>Build notes</summary>

<br>

- [`package.nix`](package.nix) follows upstream's Linux `build.sh`: 64-bit, Vulkan and OpenGL, no standalone copy.
- Licenses are upstream's: MIT for the port and its mod SDK, CC0-1.0 for the decompilation it builds from.
- `scripts/push-ci` pushes the combined tree to [`ci/combined`](https://github.com/simonwjackson/sms-pc-port/tree/ci/combined) on my fork, but no upstream CI runs there yet: upstream's workflows only trigger on `main`, and GitHub hasn't registered them on the fork. Until then, the combined tree is tested by this package's build and a run of the engine.

</details>
