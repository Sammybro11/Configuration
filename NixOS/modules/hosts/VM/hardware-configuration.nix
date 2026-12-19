{self, inputs, ... }: {
   flake.nixosModules.VMHardware = { config, lib, pkgs, modulesPath, ... }:
	{
	  imports =
	    [ (modulesPath + "/profiles/qemu-guest.nix")
	    ];

	  boot.initrd.availableKernelModules = [ "xhci_pci" "virtio_pci" "usbhid" "usb_storage" "sr_mod" ];
	  boot.initrd.kernelModules = [ ];
	  boot.kernelModules = [ ];
	  boot.extraModulePackages = [ ];

	  fileSystems."/" =
	    { device = "/dev/disk/by-uuid/c24664c9-c9dd-4ec6-bdeb-d1a5de83ad8e";
	      fsType = "ext4";
	    };

	  fileSystems."/boot" =
	    { device = "/dev/disk/by-uuid/2D58-F8F3";
	      fsType = "vfat";
	      options = [ "fmask=0077" "dmask=0077" ];
	    };

	  fileSystems."/mnt/share" =
	    { device = "share";
	      fsType = "9p";
	    };

	  swapDevices = [ ];

	  nixpkgs.hostPlatform = lib.mkDefault "aarch64-linux";
	};
}
