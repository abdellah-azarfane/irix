{ ... }: {
  flake.nixosModules.lang-devops = { pkgs, config, lib, ... }: {
    home-manager.users.${config.preferences.user.name} = {
      home.packages = with pkgs; lib.flatten [
        # --- DevOps & Configs ---
        dockerfile-language-server # Language server for Dockerfiles powered by Node.js, TypeScript, and VSCode technologies
        sqlfluff # SQL linter and auto-formatter
        sqlite # Self-contained, serverless, zero-configuration, transactional SQL database engine
        sqls # SQL language server written in Go
        taplo # TOML toolkit written in Rust
        yaml-language-server # Language Server for YAML Files
        just # Handy way to save and run project-specific commands
        just-lsp # Language server for just
      ];
    };
  };
}
