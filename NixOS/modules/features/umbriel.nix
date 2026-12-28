{ self, inputs, ... }: {
  flake.nixosModules.umbriel = { pkgs, ... }: {
    programs.umbriel = {
      enable = true;
      package = self.packages.${pkgs.stdenv.hostPlatform.system}.myUmbriel; };
  };

  perSystem = { pkgs, lib, self', ... }:
    let
      noctalia = lib.getExe' self'.packages.myNoctalia "noctalia";
    in {
      packages.myUmbriel = inputs.wrapper-modules.wrappers.umbriel.wrap {
        inherit pkgs;

        package = pkgs.umbriel.overrideAttrs (_: {
          doCheck = false;
        });

        settings = {
          general = {
            autostart = [ noctalia ];
            xwayland = true;
          };

	  output."Virtual-1" = {
		mode = "1920x1080@60";
		scale = 1.0;
	};

          input.keyboard.layout = "us";
	      input.touchpad.natural_scroll = true;

          layout = {
            gap = 5;
            mode = "scrolling";
          };

          appearance = {
            prefer_no_csd = true;
            border_width = 2;
            corner_radius = 10;
          };

          keybinds = {
            "Alt+Return" = "spawn ${lib.getExe pkgs.ghostty}";
            "Mod+Q" = "window-close";
            "Alt" = "spawn ${noctalia} msg panel-toggle launcher";
            "Alt+O" = "overview-toggle";

            "Alt+F" = "window-toggle-fullscreen";
            "Alt+Shift+F" = "window-toggle-floating";
            "Alt+C" = "column-center";

            "Alt+H" = "window-focus-left";
            "Alt+L" = "window-focus-right";
            "Alt+K" = "window-focus-up";
            "Alt+J" = "window-focus-down";

            "Alt+Shift+H" = "column-move-left";
            "Alt+Shift+L" = "column-move-right";
            "Alt+Shift+K" = "window-move-up";
            "Alt+Shift+J" = "window-move-down";

            "Alt+1" = "workspace-switch --index 1";
            "Alt+2" = "workspace-switch --index 2";
            "Alt+3" = "workspace-switch --index 3";
            "Alt+4" = "workspace-switch --index 4";
            "Alt+5" = "workspace-switch --index 5";
            "Alt+6" = "workspace-switch --index 6";
            "Alt+7" = "workspace-switch --index 7";
            "Alt+8" = "workspace-switch --index 8";
            "Alt+9" = "workspace-switch --index 9";
            "Alt+Shift+1" = "column-move-to-workspace --index 1";
            "Alt+Shift+2" = "column-move-to-workspace --index 2";
            "Alt+Shift+3" = "column-move-to-workspace --index 3";
            "Alt+Shift+4" = "column-move-to-workspace --index 4";
            "Alt+Shift+5" = "column-move-to-workspace --index 5";
            "Alt+Shift+6" = "column-move-to-workspace --index 6";
            "Alt+Shift+7" = "column-move-to-workspace --index 7";
            "Alt+Shift+8" = "column-move-to-workspace --index 8";
            "Alt+Shift+9" = "column-move-to-workspace --index 9";

            "Alt+Ctrl+H" = "window-modify-primary-extent -0.05";
            "Alt+Ctrl+L" = "window-modify-primary-extent +0.05";
            "Alt+Ctrl+J" = "window-modify-secondary-extent -0.05";
            "Alt+Ctrl+K" = "window-modify-secondary-extent +0.05";
          };
        };
      };
    };
}
