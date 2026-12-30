{ ... }:
{
  flake.nixosModules.fonts =
    { pkgs, ... }:
    {
      fonts.packages = with pkgs; [
        # ============================================================
        # Monospace — coding/terminal
        # ============================================================
        jetbrains-mono # #1 default pick for editors
        nerd-fonts.jetbrains-mono
        fira-code # ligature classic
        iosevka # narrow, actively maintained
        ibm-plex # IBM Plex Mono/Sans/Serif + Sans Arabic, active
        nerd-fonts.blex-mono # IBM Plex Mono Nerd Font (terminal glyphs)
        maple-mono.variable # modern, actively maintained
        cascadia-code # Microsoft terminal font
        julia-mono # distinctive, active
        kawkab-mono-font # Arabic-aware monospace
        dejavu_fonts # baseline coverage

        # ============================================================
        # Sans-serif — UI
        # ============================================================
        inter # dominant UI font
        roboto
        fira # Fira Sans
        rubik # Arabic + Latin UI sans
        liberation_ttf
        noto-fonts-cjk-sans
        noto-fonts-color-emoji

        # ============================================================
        # Serif — long-form writing
        # ============================================================
        eb-garamond # classic book serif
        merriweather
        lora
        cardo
        amiri # traditional Arabic serif
        scheherazade # Naskh Arabic companion

        # ============================================================
        # Fallback / Unicode coverage
        # ============================================================
        noto-fonts
        unifont # last-resort no-tofu
      ];

      fonts.fontconfig.defaultFonts = {
        serif = [
          "Amiri"
          "Scheherazade"
          "Merriweather"
          "EB Garamond"
          "Liberation Serif"
        ];
        sansSerif = [
          "Inter"
          "IBM Plex Sans"
          "Rubik"
          "Noto Sans Arabic"
          "IBM Plex Sans Arabic"
          "Liberation Sans"
        ];
        monospace = [
          "JetBrainsMono Nerd Font"
          "BlexMono Nerd Font"
          "JuliaMono"
          "Kawkab Mono"
        ];
        emoji = [
          "Noto Color Emoji"
        ];
      };
    };
}
