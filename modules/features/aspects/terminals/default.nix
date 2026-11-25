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
    };
}
