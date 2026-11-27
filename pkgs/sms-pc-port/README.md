# sms-pc-port

The native PC port of Super Mario Sunshine (GMSE01) from
[chasem-dev/sms-pc-port](https://github.com/chasem-dev/sms-pc-port), with
patches that wait on upstream pull requests.

- **Upstream commit:** [`62c83558`](https://github.com/chasem-dev/sms-pc-port/commit/62c83558b22fe6d131e34c421ee8961838a424ed),
  `main` on 2026-11-22, pinned in [`upstream.nix`](upstream.nix).
- **Build:** [`package.nix`](package.nix) follows upstream's `build.sh` for
  Linux: 64-bit, the Vulkan and OpenGL renderers, no standalone copy.
- **Game data:** none. The build contains only the engine. Run it with a
  disc image of your own copy of the game:
  `sms /path/to/your/disc.iso`. `sms --help` lists the options.
- **License:** upstream's, MIT for the port and its mod SDK, and CC0-1.0 for
  the sms-english decompilation it builds from.

## Patches

Applied in the order of [`series`](series). Each patch is the whole diff of
one upstream PR, squashed into one commit that keeps the PR's author.

| Patch | Upstream PR | State | Reason |
|---|---|---|---|
| [`startup-flags-fps-counter.patch`](startup-flags-fps-counter.patch) | [#418 Add one-launch settings flags and a standalone FPS counter](https://github.com/chasem-dev/sms-pc-port/pull/418) | Open | temporary |
| [`start-in-latest-save.patch`](start-in-latest-save.patch) | [#420 Add an opt-in Start in latest save setting](https://github.com/chasem-dev/sms-pc-port/pull/420) | Open | temporary |
| [`window-screen-format.patch`](window-screen-format.patch) | [#419 Fit the window and dock the HUD and menu chrome](https://github.com/chasem-dev/sms-pc-port/pull/419) | Open | temporary |

State checked on 2026-11-27. The PR heads the patches were made from:
#418 `68ee749`, #420 `178e677`, #419 `95d8c40`. The three PRs touch some of
the same files; applied in this order, the combined tree is the same as a Git
merge of the three PR heads.

What each patch adds, all off by default:

- `startup-flags-fps-counter`: `--name=value` flags that override one setting
  for one launch (`sms --help` lists them), and Display → FPS Counter
  (`--fps_counter=on`).
- `start-in-latest-save`: Pause → Settings → Gameplay → Start in latest save,
  which loads the newest valid save at launch.
- `window-screen-format`: the Window screen format, which fills tall and
  ultrawide windows, and the Screen edges HUD position.

## Exit rule

- When a PR merges, delete its patch and its line in `series` in one commit,
  and put `Applied-Upstream: commit:<sha>` in that commit's message.
  `scripts/check-merged` finds merged PRs.
- When upstream closes a PR without merging it, drop the patch, or keep it
  with `Forwarded: not-needed` and `Reason: incompatible` and a link to the
  decision.
- When `series` is empty, the package builds upstream as it is. Delete
  `pkgs/sms-pc-port/` when the package is no longer worth keeping here.
