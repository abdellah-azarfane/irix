{ ... }: {
  flake.nixosModules.lang-utilities = { pkgs, config, lib, ... }: {
    home-manager.users.${config.preferences.user.name} = {
      home.packages = with pkgs; lib.flatten [
        # --- General Utilities & Infrastructure ---
        # nixpkgs: Graph visualization tools
        graphviz
        # nixpkgs: Prettier, as a daemon, for improved formatting speed
        prettierd
        # nixpkgs: Readline wrapper for console programs
        rlwrap
        # nixpkgs: Parser generator tool and an incremental parsing library
        tree-sitter
        # nixpkgs: XML parsing library for C
        libxml2 # Provides xmllint for formatting XML/data
        # nixpkgs: Command-line hex viewer
        hexyl
      ];
      programs.direnv = {
        enable = true;
        nix-direnv.enable = true;
      };
    };
  };
}
