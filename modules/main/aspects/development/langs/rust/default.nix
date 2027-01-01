{ ... }: {
  flake.nixosModules.lang-rust = { pkgs, config, ... }: {
    home-manager.users.${config.preferences.user.name} = {
      home.packages = with pkgs; [
        # --- Rust ---
        # nixpkgs: Safe, concurrent, practical language (wrapper script)
        rustc # Rust compiler
        # nixpkgs: Downloads your Rust project's dependencies and builds your project
        cargo # Rust package manager
        # nixpkgs: Tool for formatting Rust code according to style guidelines
        rustfmt # Rust formatter
        # nixpkgs: Background rust code checker
        bacon # Rust background build tool
      ];
    };
  };
}
