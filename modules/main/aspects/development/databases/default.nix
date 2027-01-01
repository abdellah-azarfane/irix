{
  flake.nixosModules.databases =
    { inputs, pkgs, ... }:
    {
      nixpkgs.overlays = [ inputs.dbdelve.overlays.default ];
      environment.systemPackages = with pkgs; [
        dbdelve # A fast, native, multi-engine database client

      ];
    };
}
