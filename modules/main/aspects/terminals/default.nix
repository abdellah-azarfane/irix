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
        tealdeer # Alternative fast Rust client

        # --- Misc ---
        presenterm # Terminal based slideshow tool
        hstr # Shell history suggest box (bound to <C-H> on Shell)
      ];
    };
}
