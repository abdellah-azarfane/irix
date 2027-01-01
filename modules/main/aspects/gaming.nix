{ self, inputs, ... }: {
  flake.nixosModules.gaming =
    {
      pkgs,
      lib,
      ...
    }:
    {
      hardware.steam-hardware.enable = true;

      programs = {
        gamemode.enable = true;
        gamescope.enable = true;
        steam = {
          enable = true;
          protontricks.enable = true;
        };
      };

      environment.systemPackages = with pkgs; [
        # nixpkgs: Run commands in the same FHS environment that is used for Steam
        steam-run
        # nixpkgs: Native GOG, Epic, and Amazon Games Launcher for Linux, Windows and Mac
        heroic
      ];
    };
}
