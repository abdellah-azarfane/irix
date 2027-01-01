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
      nixd # Nix language server (newer)
      nixfmt # Official formatter
      statix # Nix linter
      manix # Nix manual in the terminal
      nix-inspect
      #    nix-du # Disk usage analyzer for nix store
      nix-melt # Ranger-like flake.lock viewer
      nix-output-monitor # Better nix build output
      nix-prefetch-github # Prefetch sources from github. Useful for computing commit hashes.
      nix-search # Search nix packages
      nix-tree # Explore nix store
      nix-update # Update nix package versions
      comma # Runs programs without installing them
    ];
  };
}
