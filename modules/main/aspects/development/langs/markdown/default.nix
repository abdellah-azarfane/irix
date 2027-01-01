{ ... }: {
  flake.nixosModules.lang-markdown = { pkgs, config, ... }: {
    home-manager.users.${config.preferences.user.name} = {
      home.packages = with pkgs; [
        # --- Markup & Typography (Markdown & Typst) ---
        markdownlint-cli2 # Fast, flexible, configuration-based command-line interface for linting Markdown/CommonMark files
        marksman # Language Server for Markdown
        typst # New markup-based typesetting system that is powerful and easy to learn
        tinymist # Integrated language service for Typst
        tectonic # TeX/LaTeX engine, wrapped with a compatible biber
        typstyle # Format your typst source code
      ];
    };
  };
}
