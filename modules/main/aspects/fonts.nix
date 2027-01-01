{ ... }:
{
  flake.nixosModules.fonts =
    { pkgs, ... }:
    {
      fonts.packages = with pkgs; [
        # ============================================================
        # Monospace — coding/terminal
        # ============================================================
        # nixpkgs: Typeface made for developers
        jetbrains-mono # #1 default pick for editors
        # nixpkgs: Nerd Fonts: JetBrains officially created font for developers
        nerd-fonts.jetbrains-mono
        # nixpkgs: Monospace font with programming ligatures
        fira-code # ligature classic
        # nixpkgs: Versatile typeface for code, from code
        iosevka # narrow, actively maintained
        # nixpkgs: IBM Plex Typeface
        ibm-plex # IBM Plex Mono/Sans/Serif + Sans Arabic, active
        # nixpkgs: Nerd Fonts: It's global, it's versatile and it's distinctly IBM
        nerd-fonts.blex-mono # IBM Plex Mono Nerd Font (terminal glyphs)
        # nixpkgs: Open source monospace variable font with round corner and ligatures for IDE and command line
        maple-mono.variable # modern, actively maintained
        # nixpkgs: Monospaced font that includes programming ligatures
        cascadia-code # Microsoft terminal font
        # nixpkgs: Monospaced font for scientific and technical computing
        julia-mono # distinctive, active
        # nixpkgs: Monospaced Arabic typeface designed for code and text-editing
        kawkab-mono-font # Arabic-aware monospace
        # nixpkgs: Typeface family based on the Bitstream Vera fonts
        dejavu_fonts # baseline coverage

        # ============================================================
        # Sans-serif — UI
        # ============================================================
        # nixpkgs: Typeface specially designed for user interfaces
        inter # dominant UI font
        # nixpkgs: This is a variable version of Roboto intended to be a 1:1 match with the official non-variable release from Google
        roboto
        # nixpkgs: Font family including Fira Sans and Fira Mono
        fira # Fira Sans
        # nixpkgs: Rubik Font - is a 5 weight Roman + Italic family
        rubik # Arabic + Latin UI sans
        # nixpkgs: Liberation Fonts, replacements for Times New Roman, Arial, and Courier New
        liberation_ttf
        # nixpkgs: Beautiful and free fonts for CJK languages
        noto-fonts-cjk-sans
        # nixpkgs: Color emoji font
        noto-fonts-color-emoji

        # ============================================================
        # Serif — long-form writing
        # ============================================================
        # nixpkgs: Digitization of the Garamond shown on the Egenolff-Berner specimen
        eb-garamond # classic book serif
        # nixpkgs: Text face designed to be pleasant to read on screens
        merriweather
        # nixpkgs: Lora Font: well-balanced contemporary serif with roots in calligraphy
        lora
        # nixpkgs: Large Unicode font specifically designed for the needs of classicists, Biblical scholars, medievalists, and linguists
        cardo
        # nixpkgs: Classical Arabic typeface in Naskh style
        amiri # traditional Arabic serif
        # nixpkgs: Font designed in a similar style to traditional Naskh typefaces
        scheherazade # Naskh Arabic companion

        # ============================================================
        # Fallback / Unicode coverage
        # ============================================================
        # nixpkgs: Beautiful and free fonts for many languages
        noto-fonts
        # nixpkgs: Unicode font for Base Multilingual Plane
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
