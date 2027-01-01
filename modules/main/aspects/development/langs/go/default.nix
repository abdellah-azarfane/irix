{ ... }: {
  flake.nixosModules.lang-go = { pkgs, config, ... }: {
    home-manager.users.${config.preferences.user.name} = {
      home.packages = with pkgs; [
        # --- Go (Lean API support) ---
        # nixpkgs: Go Programming language
        go
        # nixpkgs: Official language server for the Go language
        gopls
      ];
    };
  };
}
