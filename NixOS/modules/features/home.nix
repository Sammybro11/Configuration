{ self, inputs, ... }: {
  flake.nixosModules.home = { ... }: {
    imports = [ inputs.home-manager.nixosModules.home-manager ];

    home-manager = {
      useGlobalPkgs = true;
      useUserPackages = true;
      users.samyak = { pkgs, ... }: {
        home.stateVersion = "26.11";
        xdg.enable = true;

	home.packages = [
	    pkgs.nerd-fonts.jetbrains-mono
	];

	fonts.fontconfig.enable = true;

	programs.ghostty = {
	    enable = true;
	    enableZshIntegration = true;

	    settings = {
	        "font-family" = "JetBrainsMono Nerd Font";
		"font-size" = 12;
		"background-opacity" = 0.5;
		"background-blur" = true;
		"window-padding-x" = 12;
		"window-padding-y" = 12;
	    };
	};
      };
    };
  };
}
