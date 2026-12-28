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
          pkgs.eza
          pkgs.bat
          pkgs.fd
          pkgs.fzf
          pkgs.zoxide
          pkgs.ripgrep
        ];

        home.sessionVariables = {
          EDITOR = "nvim";
          VISUAL = "nvim";
          MANPAGER = "bat -l man -p";
          VIRTUAL_ENV_DISABLE_PROMPT = "1";
        };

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

	programs.git = {
		enable = true;
		settings = {
			user.name = "Samyak";
			user.email = "srai890890@gmail.com";
			credential."https://github.com".helper = "store";
		};
	};

        programs.neovim = {
          enable = true;
          defaultEditor = true;
          initLua = builtins.readFile ./nvim/init.lua;

          plugins = with pkgs.vimPlugins; [
            rose-pine
            mini-nvim
            nvim-lspconfig
            (nvim-treesitter.withPlugins (p: with p; [
              bash
              css
              dockerfile
              go
              html
              http
              javascript
              json
              lua
              markdown
              markdown_inline
              nix
              query
              rust
              tsx
              typescript
              vim
              vimdoc
            ]))
          ];

          extraPackages = with pkgs; [
            nixd
            alejandra
            wl-clipboard
          ];
        };

        programs.zsh = {
          enable = true;

          autosuggestion = {
            enable = true;
            highlight = "fg=#a89984";
          };

          fastSyntaxHighlighting.enable = true;

          plugins = [
            {
              name = "zsh-history-substring-search";
              src = pkgs.zsh-history-substring-search;
              file = "share/zsh/plugins/zsh-history-substring-search/zsh-history-substring-search.plugin.zsh";
            }
            {
              name = "zsh-vi-mode";
              src = pkgs.zsh-vi-mode;
              file = "share/zsh-vi-mode/zsh-vi-mode.plugin.zsh";
            }
          ];

          initContent = ''
            # History
            HISTFILE="$XDG_STATE_HOME/zsh/history"
            HISTSIZE=20000
            SAVEHIST=20000
            [[ -d "''${HISTFILE:h}" ]] || mkdir -p "''${HISTFILE:h}"
            setopt APPEND_HISTORY INC_APPEND_HISTORY HIST_IGNORE_DUPS HIST_IGNORE_SPACE HIST_EXPIRE_DUPS_FIRST HIST_FIND_NO_DUPS

            # Shell options
            setopt AUTOCD NOBEEP NUMERIC_GLOB_SORT
            FUNCNEST=100

            # PATH additions
            path=("$HOME/.local/bin" $path)
            [[ -r "$HOME/.cargo/env" ]] && . "$HOME/.cargo/env"
            [[ -d "$HOME/.elan/bin" ]] && path=("$HOME/.elan/bin" $path)

            # Completion styling (compinit runs in Home Manager)
            zstyle ':completion:*' menu select
            zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'

            # Local zsh scripts
            source "$ZDOTDIR/aliases.zsh"
            source "$ZDOTDIR/bindings.zsh"
            source "$ZDOTDIR/tools.zsh"

            # Local overrides
            [[ -r "$ZDOTDIR/local.zsh" ]] && source "$ZDOTDIR/local.zsh"
          '';
        };

        programs.starship = {
          enable = true;
          enableZshIntegration = true;
        };

        xdg.configFile = {
          "nvim/lua".source = ./nvim/lua;
          "zsh/aliases.zsh".source = ./zsh/aliases.zsh;
          "zsh/bindings.zsh".source = ./zsh/bindings.zsh;
          "zsh/tools.zsh".source = ./zsh/tools.zsh;
          "starship.toml".source = ./starship.toml;
        };
      };
    };
  };
}
