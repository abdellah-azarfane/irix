{ ... }: {
  flake.nixosModules.lang-utilities = { pkgs, config, lib, ... }: {
    home-manager.users.${config.preferences.user.name} = {
      home.packages = with pkgs; lib.flatten [
        # --- General Utilities & Infrastructure ---
        graphviz # Graph visualization tools
        prettierd # Prettier, as a daemon, for improved formatting speed
        rlwrap # Readline wrapper for console programs
        tree-sitter # Parser generator tool and an incremental parsing library
        libxml2 # XML parsing library for C
        hexyl # Command-line hex viewer
      ];
      programs.direnv = {
        enable = true;
        nix-direnv.enable = true;
      };
    };
  };
}
