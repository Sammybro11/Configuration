# SharedNix

Flake for the aarch64 NixOS VM (Umbriel + Noctalia v5).

```text
/Users/samyakrai/Configuration/SharedNix/
├── flake.nix
├── hardware-configuration.nix        # replace with VM-generated file
├── README.md
└── modules/
    ├── features/
    │   ├── noctalia.nix
    │   └── umbriel.nix
    └── hosts/
        └── VM/
            ├── configuration.nix
            └── default.nix
```

## Before rebuilding

1. Replace `hardware-configuration.nix` with the new VM's generated config:

   In the installed VM:

   ```bash
   nixos-generate-config --show-hardware-config
   ```

   Paste the output into `hardware-configuration.nix`, replacing the placeholder.

2. Copy the flake into the VM if you are not using the shared folder directly:

   ```bash
   cp -r /path/to/SharedNix ~/Configuration
   cd ~/Configuration
   git init
   git add -A
   sudo nixos-rebuild switch --flake .#VM
   ```

## Note

Umbriel's keybinds replace the packaged defaults. Add any keys you want back
from Umbriel's `examples/config.toml`.
