# Irix — NixOS Flake Configuration

Personal NixOS flake for my ASUS TUF Gaming F17 (2023) laptop (`x86_64-linux`).

## Host

- `nixosConfigurations.main` — main workstation/laptop configuration
  - Profile: `modules/hostscfg/profiles/main-workstation.nix`
  - Base profile: `modules/hostscfg/profiles/base.nix` (`system.stateVersion = "27.05"`)

## What’s inside

- **Flake layout**: `flake-parts` + `import-tree ./modules` (modular NixOS modules under `modules/`)
- **Desktop**: Niri (Wayland) + greetd, XWayland satellite, GTK/theming, Mandara
- **Hardware**: systemd-boot, CachyOS kernel (`x86_64-v3`), Intel + NVIDIA PRIME offload, Bluetooth/pipewire, power management
- **User/home**: `hjem` + Home Manager, primary user `abosafiya` (zsh)
- **System/services**: NetworkManager, pipewire, printing, flatpak, OpenRGB, ASUS services, Ollama (CUDA), etc. (feature-gated via `features.optionalServices`)
- **Disk/secrets**: disko (MainWorkstation layout) + sops-nix (`secrets/`)
- **Dev/apps**: editors (neovim/emacs/zed configs), terminals/shells, browsers, media/gaming/office/productivity tooling
- **Wrapped programs**: flake-wrapped `nh`, `jj`, `lf`, `wlr-which-key` (`modules/main/wrappedPrograms/`)

## Repository layout

```text
.
├── flake.nix
├── flake.lock
├── modules/
│   ├── base/                 # user, hjem, keymap, monitors, compose, tomlgener
│   ├── hostscfg/
│   │   ├── main/             # nixosConfigurations.main + host hardware (nvidia, disko, hardwareconf)
│   │   └── profiles/         # base/home-manager/laptop/main-workstation/server profiles
│   ├── main/
│   │   ├── aspects/          # desktop/apps (niri, browsers, dev, media, gaming, terminals, etc.)
│   │   ├── preferences/      # user/app/keymap/monitor preferences
│   │   ├── system/           # core, services, hardware, greetd, sudo, nix-ld, unfree allowlist
│   │   └── wrappedPrograms/  # wrapped package exports (nh/jj/lf/...)
│   └── parts.nix             # flake-parts helpers/options (mkNixos, exports)
├── neovim/                   # local neovim flake input
├── secrets/                  # sops secrets
└── nixos-maintenance-prompt.md
```

## Common commands

> This is my personal machine config; commands below are the safe checks I use.

```bash
# Evaluate/check flake outputs (no builds)
nix flake check --no-build

# Dry-build the main host
nixos-rebuild dry-build --flake .#main
```

## Notes

- Unfree packages are explicitly allowlisted in `modules/main/system/unfreepkg.nix`.
- Some inputs are local/path-based (e.g. `./neovim`, local emacs path in `flake.nix`) and are machine-specific.
- `modules/hostscfg/main/hardwareconf.nix`, disko config, and `secrets/` are host-sensitive; handle with care.
