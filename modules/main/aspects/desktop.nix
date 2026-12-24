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
      ];

      programs.niri = {
        enable = true;
        package = inputs.self.packages.${pkgs.stdenv.hostPlatform.system}.niri;
      };

      environment.systemPackages = [
        pkgs.xwayland-satellite
        pkgs.bibata-cursors
      ];

      fonts.packages = with pkgs; [
        # --- UI & Reading Fonts ---
        inter
        merriweather # A highly legible, beautiful serif for academic reading/PDFs
        # Best for arabic support
        ibm-plex
        amiri
        kawkab-mono-font

        # --- Code & Terminal Fonts ---
        nerd-fonts.jetbrains-mono
        julia-mono # Flawless rendering for pure mathematics and informatics notation

        # --- Fallbacks & Compatibility ---
        symbola
        liberation_ttf
      ];

      fonts.fontconfig.defaultFonts = {
        serif = [
          "Merriweather"
          "Amiri"
          "Liberation Serif"
        ];
        sansSerif = [
          "Inter"
          "IBM Plex Sans Arabic"
          "Liberation Sans"
        ];
        monospace = [
          "JetBrainsMono Nerd Font"
          "JuliaMono"
          "Kawkab Mono"
        ];
      };
    };
}
