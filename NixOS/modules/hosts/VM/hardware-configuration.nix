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
		{ device = "/dev/disk/by-uuid/e5dbbf5b-9cd2-4fe3-aafd-43c025afca0f";
			fsType = "ext4";
		};

		fileSystems."/boot" =
		{ device = "/dev/disk/by-uuid/5EFA-7969";
			fsType = "vfat";
			options = [ "fmask=0022" "dmask=0022" ];
		};

		swapDevices = [ ];

		nixpkgs.hostPlatform = lib.mkDefault "aarch64-linux";
	};
}
