{ self, inputs, ... }: {
  flake.nixosModules.desktop =
    { pkgs, ... }:
    {
      imports = [
        self.nixosModules.gtk
        self.nixosModules.development
        self.nixosModules.files
        self.nixosModules.yazi
        self.nixosModules.media
        self.nixosModules.terminals
        self.nixosModules.monitoring
        self.nixosModules.browsers
        self.nixosModules.gaming
        self.nixosModules.docs
        self.nixosModules.networks
        self.nixosModules.wallust
        self.nixosModules.mandara
        self.nixosModules.ml
        self.nixosModules.office
        self.nixosModules.productivity
        self.nixosModules.fonts
      ];

      programs.niri = {
        enable = true;
        package = inputs.self.packages.${pkgs.stdenv.hostPlatform.system}.niri;
      };

      environment.systemPackages = [
        pkgs.xwayland-satellite
        pkgs.bibata-cursors
      ];

      # Font packages + fontconfig.defaultFonts now live in fonts.nix
      # (self.nixosModules.fonts, imported above).
    };
}
