{ ... }: {
  flake.nixosModules.browsers =
    { pkgs, inputs, ... }:
    {
      nixpkgs.overlays = [
        inputs.helium-flake.overlays.default
      ];
      environment.systemPackages = with pkgs; [
        inputs.zen-browser-flake.packages.${pkgs.stdenv.hostPlatform.system}.default
        helium
      ];
    };
}
