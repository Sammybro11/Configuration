{ self, ... }: {
  flake.nixosModules.VMConfiguration = { pkgs, ... }: {
    imports = [ 
	self.nixosModules.umbriel
	self.nixosModules.home
    ];

    environment.systemPackages = with pkgs; [
        pkgs.librewolf
        neovim
	git
	opencode
    ];

    boot.loader.systemd-boot.enable = true;
    boot.loader.efi.canTouchEfiVariables = true;

    networking.hostName = "nixos";
    networking.networkmanager.enable = true;

    services.openssh = {
      enable = true;
      openFirewall = true;
      settings.PasswordAuthentication = true;
    };

    services.xserver.enable = true;
    services.displayManager.sddm.enable = true;
    services.displayManager.defaultSession = "umbriel";
    services.desktopManager.plasma6.enable = true;

    # UTM shared folder / clipboard support
    services.spice-vdagentd.enable = true;
    services.spice-webdavd.enable = true;
    
    users.users.samyak = {
        isNormalUser = true;
        extraGroups = [ "wheel" "networkmanager" ];
    };

    system.stateVersion = "27.05";
  };
}
