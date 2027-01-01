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
        steam-run # Run commands in the same FHS environment that is used for Steam
        heroic # Native GOG, Epic, and Amazon Games Launcher for Linux, Windows and Mac
      ];
    };
}
