{
  flake.nixosModules.databases =
    { inputs, pkgs, ... }:
    {
      nixpkgs.overlays = [ inputs.dbdelve.overlays.default ];
      environment.systemPackages = with pkgs; [
        # nixpkgs: A fast, native, multi-engine database client
        dbdelve # a lightweight database management written in rust

      ];
    };
}
