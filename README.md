# NixOS configuration

The `pc` flake output combines the machine's NixOS configuration with the `bobini` Home Manager profile. A NixOS rebuild applies both.

| Location | Contents |
| --- | --- |
| `hosts/pc/` | Module selection, boot, networking, and generated hardware settings |
| `homes/bobini/` | User-specific packages, preferences, and Home Manager imports |
| `modules/nixos/` | System services, drivers, desktop installation, and Nix settings |
| `modules/home-manager/` | User applications, shell configuration, desktop preferences, and user services |
| `assets/` | Wallpapers and color schemes |
| `secrets/` | Encrypted agenix secrets and recipient definitions |

Select system modules in `hosts/pc/default.nix` and user modules in `homes/bobini/default.nix`.

Build without activating the configuration.

```sh
nix build --no-link .#nixosConfigurations.pc.config.system.build.toplevel
```

Apply the configuration.

```sh
sudo nixos-rebuild switch --flake .#pc
```

Format Nix files with `nix fmt -- path/to/file.nix`.

Based on [moskas/nixos-config](https://github.com/moskas/nixos-config).
