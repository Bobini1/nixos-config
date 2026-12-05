# NixOS configuration

The `pc` and `wsl` outputs each rebuild NixOS and the `bobini` Home Manager profile together.

| Location | Contents |
| --- | --- |
| `hosts/pc/` | Module selection, boot, networking, and generated hardware settings |
| `hosts/wsl/` | NixOS on WSL and Docker Desktop integration |
| `homes/bobini/` | User-specific packages, preferences, and Home Manager imports |
| `modules/nixos/` | System services, drivers, desktop installation, and Nix settings |
| `modules/home-manager/` | User applications, shell configuration, desktop preferences, and user services |
| `assets/` | Wallpapers and color schemes |
| `secrets/` | Encrypted agenix secrets and recipient definitions |

Both hosts import `modules/nixos/common.nix` and `homes/bobini/common.nix`. Put desktop settings in `homes/bobini/default.nix` and WSL settings in `homes/bobini/wsl.nix`.

## Desktop
| `hosts/wsl/` | NixOS on WSL and Docker Desktop integration |

Build without activating the configuration.

```sh
nix build --no-link .#nixosConfigurations.pc.config.system.build.toplevel
```

Apply the configuration.

```sh
sudo nixos-rebuild switch --flake .#pc
```

## WSL

Run these commands inside the NixOS distribution. The flake uses the name `wsl` even though the hostname is `BOBINI-PC`.

```sh
cd ~/nixos-config
nix build --no-link .#nixosConfigurations.wsl.config.system.build.toplevel
sudo nixos-rebuild switch --flake .#wsl
```

Interactive terminals start Nushell. Select a Nerd Font in Windows Terminal for the prompt icons. For Docker access, enable integration for NixOS in Docker Desktop.

## Formatting

Format Nix files with `nix fmt -- path/to/file.nix`.

Based on [moskas/nixos-config](https://github.com/moskas/nixos-config).
