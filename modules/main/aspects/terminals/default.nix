{ self, ... }: {
  flake.nixosModules.terminals =
    {
      pkgs,
      config,
      ...
    }:
    {
      imports = [
        self.nixosModules.zsh
        self.nixosModules.kitty
        self.nixosModules.shell-common
        self.nixosModules.nushell
        self.nixosModules.starship
        self.nixosModules.multiplexers
      ];

      environment.systemPackages = with pkgs; [
        # --- Documentation ---
        # nixpkgs: Very fast implementation of tldr in Rust
        tealdeer # Alternative fast Rust client

        # --- Misc ---
        # nixpkgs: Terminal based slideshow tool
        presenterm # Terminal based slideshow tool
        # nixpkgs: Shell history suggest box - easily view, navigate, search and use your command history
        hstr # Shell history suggest box (bound to <C-H> on Shell)
      ];
    };
}
