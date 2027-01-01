{ ... }: {
  flake.nixosModules.lang-web = { pkgs, config, ... }: {
    home-manager.users.${config.preferences.user.name} = {
      home.packages = with pkgs; [
        # --- Web Tooling & Formatters ---
        # nixpkgs: Toolchain of the web
        biome # Replaces Prettier & ESLint entirely
        # nixpkgs: HTML/CSS/JSON/ESLint language servers extracted from vscode
        vscode-langservers-extracted # Includes HTML, CSS, JSON
        # nixpkgs: Draw UML diagrams using a simple and human readable text description
        plantuml

        # nixpkgs: Open-source Java Development Kit
        jre       # Provides Java, required for PlantUML
      ];
    };
  };
}
