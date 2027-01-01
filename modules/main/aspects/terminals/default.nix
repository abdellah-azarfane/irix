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
        tealdeer # Very fast implementation of tldr in Rust

        # --- Misc ---
        presenterm # Terminal based slideshow tool
        hstr # Shell history suggest box - easily view, navigate, search and use your command history
      ];
    };
}
