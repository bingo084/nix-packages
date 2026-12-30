# nix-packages

Personal Nix packages built with the caller's Nixpkgs.

Add this input to your flake.

```nix
inputs.nix-packages = {
  url = "github:bingo084/nix-packages";
  flake = false;
};
```

With `inputs` in scope, add the overlay to a NixOS module.

```nix
nixpkgs.overlays = [
  (final: _prev: import inputs.nix-packages { pkgs = final; })
];
```

Use `pkgs.mactahoe-icon-theme`, `pkgs.mark-shot` (x86_64 Linux AppImage) or `pkgs.qml-niri` in your configuration. Your flake lock pins the package definitions.
`pkgs.cheese-tiger` provides patched Rime data with the sentence model. It can be used as the source of a recursive Home Manager data file.

Run `nix-build -A qml-niri` locally with `<nixpkgs>` on the Nix search path.

[Update packages](https://github.com/bingo084/nix-packages/actions/workflows/update.yml)
checks upstream releases daily or on manual dispatch and builds changed packages
with nixos-unstable before committing and pushing the updates.
After each push, the bot mentions the repository owner in one public comment
on the last commit, listing the updates and linking to the workflow run.
Partial failures are flagged in the comment. No new commits means no comment.
