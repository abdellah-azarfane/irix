{ ... }: {
  flake.nixosModules.lang-python = { pkgs, config, lib, ... }: {
    home-manager.users.${config.preferences.user.name} = {
      home.packages = with pkgs; lib.flatten [
        # --- Python (Editor Support Only - Runtimes go in project flakes) ---
        # nixpkgs: Type checker for the Python language
        pyright
        # nixpkgs: Extremely fast Python linter and code formatter
        ruff
        # nixpkgs: Jupyter notebooks as Markdown documents, Julia, Python or R scripts
        python3Packages.jupytext
      ];
    };
  };
}
