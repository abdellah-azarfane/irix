{ ... }: {
  flake.nixosModules.lang-utilities = { pkgs, config, lib, ... }: {
    home-manager.users.${config.preferences.user.name} = {
      home.packages = with pkgs; lib.flatten [
        # --- General Utilities & Infrastructure ---
        graphviz
        prettierd
        rlwrap
        socat
        tree-sitter
      ];
      programs.direnv = {
        enable = true;
        nix-direnv.enable = true;
      };
    };
  };
}
