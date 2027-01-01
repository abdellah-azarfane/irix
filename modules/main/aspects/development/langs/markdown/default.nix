{ ... }: {
  flake.nixosModules.lang-markdown = { pkgs, config, ... }: {
    home-manager.users.${config.preferences.user.name} = {
      home.packages = with pkgs; [
        # --- Markup & Typography (Markdown & Typst) ---
        # nixpkgs: Fast, flexible, configuration-based command-line interface for linting Markdown/CommonMark files
        markdownlint-cli2
        # nixpkgs: Language Server for Markdown
        marksman
        # nixpkgs: New markup-based typesetting system that is powerful and easy to learn
        typst # Replaces LaTeX
        # nixpkgs: Integrated language service for Typst
        tinymist # Typst LSP
        # nixpkgs: TeX/LaTeX engine, wrapped with a compatible biber
        tectonic
        # nixpkgs: Format your typst source code
        typstyle
      ];
    };
  };
}
