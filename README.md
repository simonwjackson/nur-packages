# nur-packages

My [NUR](https://github.com/nix-community/NUR) package set. Most of what's here is software I've changed and sent upstream, packaged so I can use the changes while the pull requests wait.

Each package builds its upstream project at a pinned commit and applies my patches on top. Nothing is forked. When a PR merges, its patch goes; when they've all merged, the package is just upstream.

## Packages

<table>
<tr>
<td width="200"><img alt="Super Mario Sunshine filling a 32:9 window" src="https://github.com/user-attachments/assets/a182ba80-b8ec-4563-a531-9ec95ab55336"></td>
<td>

**[sms-pc-port](pkgs/sms-pc-port)**<br>
Super Mario Sunshine, running natively. Adds a Window screen format for tall and ultrawide windows, a HUD that docks to the screen edges, starting in your latest save, and one-launch flags.<br>
<sub>3 patches · waiting on [#418](https://github.com/chasem-dev/sms-pc-port/pull/418), [#419](https://github.com/chasem-dev/sms-pc-port/pull/419), [#420](https://github.com/chasem-dev/sms-pc-port/pull/420) · `x86_64-linux`</sub>

</td>
</tr>
</table>

## Using it

```sh
nix run github:simonwjackson/nur-packages#sms-pc-port -- /path/to/your/disc.iso
```

Or add it to a flake:

```nix
inputs.nur-packages.url = "github:simonwjackson/nur-packages";
inputs.nur-packages.inputs.nixpkgs.follows = "nixpkgs";

# then: nur-packages.packages.x86_64-linux.sms-pc-port
#   or: nixpkgs.overlays = [ nur-packages.overlays.default ];
```

<details>
<summary>Other ways in: without flakes, or just the patches</summary>

<br>

From a clone, without flakes:

```sh
nix-build --arg pkgs 'import <nixpkgs> {}' -A sms-pc-port
```

Only the patches, in order, for your own build of the same upstream commit:

```nix
somePackage.overrideAttrs (old: {
  patches = (old.patches or [ ]) ++ nur-packages.lib.patches.sms-pc-port;
})
```

They apply to the commit pinned in `pkgs/<package>/upstream.nix`. Another commit may need a refresh.

</details>

> [!IMPORTANT]
> No game data lives here. Game packages build the engine only and read everything else from a disc image of your own copy.

## Bugs

Issues are off here on purpose. A bug in the game goes to its upstream project; a bug in one of my changes goes on its pull request, where the fix will land anyway.

---

<sub>How the patches are kept, refreshed and dropped: [MAINTAINING.md](MAINTAINING.md). The Nix code here is [MIT](LICENSE); each package keeps its upstream's license.</sub>
