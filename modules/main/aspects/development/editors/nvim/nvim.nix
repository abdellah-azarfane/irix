{
  flake.nixosModules.nvim =
    {
      pkgs,
      config,
      inputs,
      ...
    }:
    let
      system = pkgs.stdenv.hostPlatform.system;
    in
    {

      environment.systemPackages = [
        pkgs.neovide # Simple, no-nonsense, cross-platform graphical user interface for Neovim
        inputs.my-neovim.packages.${pkgs.stdenv.hostPlatform.system}.default # Vim text editor fork focused on extensibility and agility
      ];
    };
}
