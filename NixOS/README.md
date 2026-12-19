# Dendritic Flakes NixOS Configuration

Flake for the aarch64 NixOS VM (Umbriel + Noctalia v5).

```text
Configuration/NixOS
├── flake.nix
├── hardware-configuration.nix
├── README.md
└── modules/
    ├── features/
    │   ├── noctalia.nix
    │   ├── home.nix
    │   └── umbriel.nix
    └── hosts/
        └── VM/
            ├── configuration.nix
            └── default.nix
```

## Miscellaneous Notes

Flakes evaluate from the Git-tracked file set, not the raw directory. Untracked files aren’t copied into the flake source.
