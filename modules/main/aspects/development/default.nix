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
      nixd # Feature-rich Nix language server interoperating with C++ nix
      nixfmt # Official formatter for Nix code
      statix # Lints and suggestions for the nix programming language
      manix # Fast CLI documentation searcher for Nix
      nix-inspect # Interactive TUI for inspecting nix configs and other expressions
      #    nix-du # Disk usage analyzer for nix store
      nix-melt # Ranger-like flake.lock viewer
      nix-output-monitor # Processes output of Nix commands to show helpful and pretty information
      nix-prefetch-github # Prefetch sources from github
      nix-search # Nix-channel-compatible package search
      nix-tree # Interactively browse a Nix store paths dependencies
      nix-update # Swiss-knife for updating nix packages
      comma # Runs programs without installing them
    ];
  };
}
