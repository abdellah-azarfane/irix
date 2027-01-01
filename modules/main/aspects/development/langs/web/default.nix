{ ... }: {
  flake.nixosModules.lang-web = { pkgs, config, ... }: {
    home-manager.users.${config.preferences.user.name} = {
      home.packages = with pkgs; [
        # --- Web Tooling & Formatters ---
        biome # Toolchain of the web
        vscode-langservers-extracted # HTML/CSS/JSON/ESLint language servers extracted from vscode
        plantuml # Draw UML diagrams using a simple and human readable text description

        jre # Open-source Java Development Kit
      ];
    };
  };
}
