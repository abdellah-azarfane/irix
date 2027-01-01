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
        # nixpkgs: Simple, no-nonsense, cross-platform graphical user interface for Neovim
        pkgs.neovide
        # nixpkgs: Vim text editor fork focused on extensibility and agility
        inputs.my-neovim.packages.${pkgs.stdenv.hostPlatform.system}.default
      ];
    };
}
