{
  description = "Irix Standalone Emacs Module";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
  };

  outputs = { self, nixpkgs, ... }: {
    homeManagerModules.default =
      {
        config,
        lib,
        pkgs,
        ...
      }:
      {
        programs.emacs = {
          enable = true;
          package = if pkgs.stdenv.hostPlatform.isDarwin then pkgs.emacs else pkgs.emacs-pgtk; # Native Wayland support
          extraPackages = epkgs: [ epkgs.vterm ]; # Pre-compile vterm module for faster builds
        };

        services.emacs = {
          enable = true;
          client.enable = true;
          #    defaultEditor = true;
          #   startWithUserSession = "graphical"; # Wait for Wayland to start before launching
        };

        home.packages = with pkgs; [
          # Required by Emacs core functionality
          git
          ripgrep
          fd
          gcc # C / C++
          rustc # Rust (or cargo-script / rust-script for fast single-block runs)
          cargo
          jdk # Java (javac + java)
          sqlite # SQLite CLI for quick local SQL blocks
          findutils
          gnumake
          libvterm
          dockfmt
          nasm
          binutils
          (hunspell.withDicts (
            dicts: with dicts; [
              fr-any
              en_US
            ]
          ))
        ];

        home.sessionPath = [
          "${config.home.homeDirectory}/.config/emacs/bin"
        ];

        xdg.configFile."doom".source =
          config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/dev/irix/emaxy/dots";

        home.activation.installDoomEmacs = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
          export EMACSDIR="${config.home.homeDirectory}/.config/emacs"
          # Clean up corrupted or empty engine folders
          if [ -d "$EMACSDIR" ] && [ ! -f "$EMACSDIR/bin/doom" ]; then
            rm -rf "$EMACSDIR"
          fi
          # Clone the pristine Doom framework
          if [ ! -d "$EMACSDIR" ]; then
            echo "🚀 Bootstrapping Doom Emacs engine..."
            ${pkgs.git}/bin/git clone --depth 1 https://github.com/doomemacs/doomemacs "$EMACSDIR"
            echo "✅ Doom Emacs downloaded. Remember to run 'doom install' or 'doom sync' manually."
          fi
        '';
      };
  };
}
