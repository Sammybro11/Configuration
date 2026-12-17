{ self, inputs, ... }: {
  flake.nixosConfigurations.VM = inputs.nixpkgs.lib.nixosSystem {
    system = "aarch64-linux";
    modules = [
      self.nixosModules.VMConfiguration
      ../../../hardware-configuration.nix
    ];
  };
}
