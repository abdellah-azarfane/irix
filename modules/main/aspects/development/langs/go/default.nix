{ ... }: {
  flake.nixosModules.lang-go = { pkgs, config, ... }: {
    home-manager.users.${config.preferences.user.name} = {
      home.packages = with pkgs; [
        # --- Go (Lean API support) ---
        go # Go Programming language
        gopls # Official language server for the Go language
      ];
    };
  };
}
