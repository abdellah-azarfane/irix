{ ... }: {
  flake.nixosModules.browsers =
    { pkgs, inputs, ... }:
    {
      nixpkgs.overlays = [
        inputs.helium-flake.overlays.default
      ];
      environment.systemPackages = with pkgs; [
        # nixpkgs: Experience tranquillity while browsing the web without people tracking you!
        inputs.zen-browser-flake.packages.${pkgs.stdenv.hostPlatform.system}.default
        # nixpkgs: Private, fast, and honest web browser based on Chromium
        helium
      ];
    };
}
