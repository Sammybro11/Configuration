{
  description = "NixOS VM with Umbriel + Noctalia";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

    flake-parts.url = "github:hercules-ci/flake-parts";
    import-tree.url = "github:vic/import-tree";

    wrapper-modules.url = "github:nix-community/nix-wrapper-modules";

    # Home manager
    home-manager = {
	url = "github:nix-community/home-manager";
  	inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = inputs:
    inputs.flake-parts.lib.mkFlake { inherit inputs; } {
      systems = [ "aarch64-linux" ];
      imports = [ (inputs.import-tree ./modules) ];
    };
}
