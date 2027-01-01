{ ... }: {
  flake.nixosModules.lang-devops = { pkgs, config, lib, ... }: {
    home-manager.users.${config.preferences.user.name} = {
      home.packages = with pkgs; lib.flatten [
        # --- DevOps & Configs ---
        # nixpkgs: Language server for Dockerfiles powered by Node.js, TypeScript, and VSCode technologies
        dockerfile-language-server
        # nixpkgs: SQL linter and auto-formatter
        sqlfluff
        # nixpkgs: Self-contained, serverless, zero-configuration, transactional SQL database engine
        sqlite
        # nixpkgs: SQL language server written in Go
        sqls
        # nixpkgs: TOML toolkit written in Rust
        taplo # TOML
        # nixpkgs: Language Server for YAML Files
        yaml-language-server
        # nixpkgs: Handy way to save and run project-specific commands
        just
        # nixpkgs: Language server for just
        just-lsp
      ];
    };
  };
}
