{
  flake.nixosModules.databases =
    { inputs, pkgs, ... }:
    {
      nixpkgs.overlays = [ inputs.dbdelve.overlays.default ];
      environment.systemPackages = with pkgs; [
        dbdelve # a lightweight database management written in rust

      ];
    };
}
