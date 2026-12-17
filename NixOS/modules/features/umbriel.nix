{ self, inputs, ... }: {
  flake.nixosModules.umbriel = { pkgs, ... }: {
    programs.umbriel = {
      enable = true;
      package = self.packages.${pkgs.stdenv.hostPlatform.system}.myUmbriel;
    };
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

          input.keyboard.layout = "us";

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
            "Mod+Return" = "spawn ${lib.getExe pkgs.kitty}";
            "Mod+Q" = "window-close";
            "Mod+S" = "spawn ${noctalia} msg panel-toggle launcher";
            "Mod+O" = "overview-toggle";

            "Mod+F" = "window-toggle-fullscreen";
            "Mod+Shift+F" = "window-toggle-floating";
            "Mod+C" = "column-center";

            "Mod+H" = "window-focus-left";
            "Mod+L" = "window-focus-right";
            "Mod+K" = "window-focus-up";
            "Mod+J" = "window-focus-down";

            "Mod+Shift+H" = "column-move-left";
            "Mod+Shift+L" = "column-move-right";
            "Mod+Shift+K" = "window-move-up";
            "Mod+Shift+J" = "window-move-down";

            "Mod+1" = "workspace-switch 1";
            "Mod+2" = "workspace-switch 2";
            "Mod+3" = "workspace-switch 3";
            "Mod+Shift+1" = "column-move-to-workspace 1";
            "Mod+Shift+2" = "column-move-to-workspace 2";
            "Mod+Shift+3" = "column-move-to-workspace 3";

            "Mod+Ctrl+H" = "window-modify-primary-extent -0.05";
            "Mod+Ctrl+L" = "window-modify-primary-extent +0.05";
            "Mod+Ctrl+J" = "window-modify-secondary-extent -0.05";
            "Mod+Ctrl+K" = "window-modify-secondary-extent +0.05";
          };
        };
      };
    };
}
