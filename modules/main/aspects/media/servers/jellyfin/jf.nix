{...}: {
  flake.nixosModules.jellyfin = { pkgs, lib, ... }: {
    environment.systemPackages = with pkgs; [
      # nixpkgs: Free Software Media System
      jellyfin
      ];
  };
}
