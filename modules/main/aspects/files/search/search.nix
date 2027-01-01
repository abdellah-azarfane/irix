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
          dust # du, but more intuitive
          eza # Modern, maintained replacement for ls
          file # Program that shows the type of files
          lsof # Tool to list open files
          p7zip # New p7zip fork with additional codecs and improvements
          rar # Utility for RAR archives
          unzip # Extraction utility for archives compressed in .zip format
          zip # Compressor/archiver for creating and modifying zipfiles
          zstd # Zstandard real-time compression algorithm

          # --- Text & Data Processing ---
          gawk # GNU implementation of the Awk programming language
          jq # Lightweight and flexible command-line JSON processor
          yq # Command-line YAML/XML/TOML processor - jq wrapper for YAML, XML, TOML documents
          sd # Intuitive find & replace CLI (sed alternative)
          miller # Like awk, sed, cut, join, and sort for data formats such as CSV, TSV, JSON, JSON Lines, and positionally-indexed
          visidata # Interactive terminal multitool for tabular data

          # --- Search & Navigation ---
          fd # Simple, fast and user-friendly alternative to find
          ripgrep # Utility that combines the usability of The Silver Searcher with the raw speed of grep
          ripgrep-all # Ripgrep, but also search in PDFs, E-Books, Office documents, zip, tar.gz, and more
          plocate # Much faster locate
          repgrep # Interactive replacer for ripgrep that makes it easy to find and replace across files on the command line
          broot # Interactive tree view, a fuzzy search, a balanced BFS descent and customizable commands

          # --- Utilities & Viewers ---
          duckdb # Embeddable SQL OLAP Database Management System
          thunar # Xfce file manager
          tumbler # D-Bus thumbnailer service
          thunar-volman # Thunar extension for automatic management of removable drives and media
          thunar-archive-plugin # Thunar plugin providing file context menus for archives
          less # More advanced file pager than 'more'
          tree # Command to produce a depth indented directory listing
          trash-cli # Command line interface to the freedesktop.org trashcan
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
