{ ... }: {
  flake.nixosModules.lang-rust = { pkgs, config, ... }: {
    home-manager.users.${config.preferences.user.name} = {
      home.packages = with pkgs; [
        # --- Rust ---
        rustc # Safe, concurrent, practical language (wrapper script)
        cargo # Downloads your Rust project's dependencies and builds your project
        rustfmt # Tool for formatting Rust code according to style guidelines
        bacon # Background rust code checker
      ];
    };
  };
}
