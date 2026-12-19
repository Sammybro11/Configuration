{ self, inputs, ... }: {
  flake.nixosModules.home = { ... }: {
    imports = [ inputs.home-manager.nixosModules.home-manager ];

    home-manager = {
      useGlobalPkgs = true;
      useUserPackages = true;
      users.samyak = { ... }: {
        home.stateVersion = "26.11";
        xdg.enable = true;
      };
    };
  };
}
