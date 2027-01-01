{ self, ... }:
{
  flake.nixosModules.files =
    { pkgs, config, ... }:
    let
      user = config.preferences.user.name;
    in
    {
      imports = [
        self.nixosModules.env
      ];
      home-manager.users.${user} = {
        home.packages = with pkgs; [
          # --- File & Archive Interactions ---
          # nixpkgs: du, but more intuitive
          dust # Modern du replacement with colors
          # nixpkgs: Modern, maintained replacement for ls
          eza # Modern ls replacement
          # nixpkgs: Program that shows the type of files
          file # Determine file types
          # nixpkgs: Tool to list open files
          lsof # Tool to list open files
          # nixpkgs: New p7zip fork with additional codecs and improvements
          p7zip # 7-Zip archiver
          # nixpkgs: Utility for RAR archives
          rar
          # nixpkgs: Extraction utility for archives compressed in .zip format
          unzip # Extract ZIP archives
          # nixpkgs: Compressor/archiver for creating and modifying zipfiles
          zip # Create ZIP archives
          # nixpkgs: Zstandard real-time compression algorithm
          zstd # Compression algorithm

          # --- Text & Data Processing ---
          # nixpkgs: GNU implementation of the Awk programming language
          gawk # GNU awk
          # nixpkgs: Lightweight and flexible command-line JSON processor
          jq # JSON processor
          # nixpkgs: Command-line YAML/XML/TOML processor - jq wrapper for YAML, XML, TOML documents
          yq # Command-line YAML, JSON, XML, and TOML processor
          # nixpkgs: Intuitive find & replace CLI (sed alternative)
          sd # Better sed
          # nixpkgs: Like awk, sed, cut, join, and sort for data formats such as CSV, TSV, JSON, JSON Lines, and positionally-indexed
          miller # Like awk, sed, cut, join, and sort for data formats
          # nixpkgs: Interactive terminal multitool for tabular data
          visidata # Terminal spreadsheet multitool for tabular data

          # --- Search & Navigation ---
          # nixpkgs: Simple, fast and user-friendly alternative to find
          fd # Better find
          # nixpkgs: Utility that combines the usability of The Silver Searcher with the raw speed of grep
          ripgrep # Silver searcher plus grep
          # nixpkgs: Ripgrep, but also search in PDFs, E-Books, Office documents, zip, tar.gz, and more
          ripgrep-all # Ripgrep for extended file types
          # nixpkgs: Much faster locate
          plocate # A much faster locate
          # nixpkgs: Interactive replacer for ripgrep that makes it easy to find and replace across files on the command line
          repgrep # Interactive find & replace within files
          # nixpkgs: Interactive tree view, a fuzzy search, a balanced BFS descent and customizable commands
          broot # Interactive tree view

          # --- Utilities & Viewers ---
          # nixpkgs: Embeddable SQL OLAP Database Management System
          duckdb # Embeddable SQL OLAP database (required for yazi duckdb plugin)
          # nixpkgs: Xfce file manager
          thunar
          # nixpkgs: D-Bus thumbnailer service
          tumbler
          # nixpkgs: Thunar extension for automatic management of removable drives and media
          thunar-volman
          # nixpkgs: Thunar plugin providing file context menus for archives
          thunar-archive-plugin
          # nixpkgs: More advanced file pager than 'more'
          less # Pager
          # nixpkgs: Command to produce a depth indented directory listing
          tree
          # nixpkgs: Command line interface to the freedesktop.org trashcan
          trash-cli # Interact with trashcan
        ];

        # ==========================================
        # Search & History TUIs
        # ==========================================

        ## Atuin (Shell History Tracker)
        programs.atuin = {
          enable = true;
          enableZshIntegration = true;
          settings = {
            auto_sync = false;
            sync_enabled = false;
            search_mode = "fuzzy";
            filter_mode = "global";
            style = "full";
            show_preview = true;
            show_help = false;
            show_tabs = true;
            inline_height = 25;
            max_preview_height = 10;
            keymap_mode = "vim-insert";
            invert = false;
            enter_accept = false;
            exit_mode = "return-original";
          };
        };

        ## FZF (Global Fuzzy Finder)
        programs.fzf = {
          enable = true;
          enableBashIntegration = true;

          # Disable fzf's Ctrl-R history widget so Atuin can take priority without collision
          historyWidget.command = "";

          # Default command for file finding
          defaultCommand = "fd --type f --strip-cwd-prefix";

          # Default options applied to all fzf invocations
          defaultOptions = [
            "--preview-window=right:50%:wrap"
            "--color=bg+:-1,bg:-1,border:240,spinner:108,hl:108,fg:252,header:108,info:108,pointer:161,marker:161,fg+:252,prompt:161,hl+:161"
            "--border=sharp"
            "--margin=1"
            "--padding=1"
          ];

          # Custom color scheme
          colors = {
            "bg+" = "-1";
            "bg" = "-1";
            "border" = "240";
            "spinner" = "108";
            "hl" = "108";
            "fg" = "252";
            "header" = "108";
            "info" = "108";
            "pointer" = "161";
            "marker" = "161";
            "fg+" = "252";
            "prompt" = "161";
            "hl+" = "161";
          };
        };
      };
    };
}
