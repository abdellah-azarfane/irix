{ self, ... }: {
  flake.nixosModules.development = { pkgs, ... }: {
    imports = [
      self.nixosModules.editors
      self.nixosModules.android
      self.nixosModules.databases
      ## languages
      self.nixosModules.langs
      ###
      self.nixosModules.misc
      #      self.nixosModules.hermes
      self.nixosModules.vcs
      self.nixosModules.virt
      self.nixosModules.sops
    ];

    environment.systemPackages = with pkgs; [
      # --- Nix ---
      # nixpkgs: Feature-rich Nix language server interoperating with C++ nix
      nixd # Nix language server (newer)
      # nixpkgs: Official formatter for Nix code
      nixfmt # Official formatter
      # nixpkgs: Lints and suggestions for the nix programming language
      statix # Nix linter
      # nixpkgs: Fast CLI documentation searcher for Nix
      manix # Nix manual in the terminal
      # nixpkgs: Interactive TUI for inspecting nix configs and other expressions
      nix-inspect
      #    nix-du # Disk usage analyzer for nix store
      # nixpkgs: Ranger-like flake.lock viewer
      nix-melt # Ranger-like flake.lock viewer
      # nixpkgs: Processes output of Nix commands to show helpful and pretty information
      nix-output-monitor # Better nix build output
      # nixpkgs: Prefetch sources from github
      nix-prefetch-github # Prefetch sources from github. Useful for computing commit hashes.
      # nixpkgs: Nix-channel-compatible package search
      nix-search # Search nix packages
      # nixpkgs: Interactively browse a Nix store paths dependencies
      nix-tree # Explore nix store
      # nixpkgs: Swiss-knife for updating nix packages
      nix-update # Update nix package versions
      # nixpkgs: Runs programs without installing them
      comma # Runs programs without installing them
    ];
  };
}
