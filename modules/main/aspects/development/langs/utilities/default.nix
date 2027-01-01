{ ... }: {
  flake.nixosModules.lang-utilities = { pkgs, config, lib, ... }: {
    home-manager.users.${config.preferences.user.name} = {
      home.packages = with pkgs; lib.flatten [
        # --- General Utilities & Infrastructure ---
        graphviz
        prettierd
        rlwrap
        tree-sitter
        libxml2 # Provides xmllint for formatting XML/data
        hexyl
      ];
      programs.direnv = {
        enable = true;
        nix-direnv.enable = true;
      };
    };
  };
}
