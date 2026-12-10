# FieldCraft for NixOS

Unofficial Nix packaging of the upstream FieldCraft 0.10.1 x86_64 Linux AppImage. The release binary is downloaded and verified against its published SHA-256; it is not built from source. Upstream also provides a source-build flake.

Requires Nix with flakes enabled and x86_64 Linux:

```sh
nix build path:.#fieldcraft
nix run path:.#fieldcraft
```

To install system-wide, add this repository as a flake input (use a `path:` URL until published), import its `nixosModules.default`, and set `programs.fieldcraft.enable = true;`. The module uses the host's nixpkgs; the standalone package uses the lock file. This package does not configure FieldCraft.

Upstream: https://github.com/tangency-labs/fieldcraft. Consult upstream for licensing, bundled components and notices. This is an independent packaging project.
