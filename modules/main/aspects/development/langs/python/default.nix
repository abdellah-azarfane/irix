{ ... }: {
  flake.nixosModules.lang-python = { pkgs, config, lib, ... }: {
    home-manager.users.${config.preferences.user.name} = {
      home.packages = with pkgs; lib.flatten [
        # --- Python (Editor Support Only - Runtimes go in project flakes) ---
        pyright # Type checker for the Python language
        ruff # Extremely fast Python linter and code formatter
        python3Packages.jupytext # Jupyter notebooks as Markdown documents, Julia, Python or R scripts
      ];
    };
  };
}
