{ ... }:
{
  flake.nixosModules.fonts =
    { pkgs, ... }:
    {
      fonts.packages = with pkgs; [
        # ============================================================
        # Monospace — coding/terminal
        # ============================================================
        jetbrains-mono # Typeface made for developers
        nerd-fonts.jetbrains-mono # Nerd Fonts: JetBrains officially created font for developers
        fira-code # Monospace font with programming ligatures
        iosevka # Versatile typeface for code, from code
        ibm-plex # IBM Plex Typeface
        nerd-fonts.blex-mono # Nerd Fonts: It's global, it's versatile and it's distinctly IBM
        maple-mono.variable # Open source monospace variable font with round corner and ligatures for IDE and command line
        cascadia-code # Monospaced font that includes programming ligatures
        julia-mono # Monospaced font for scientific and technical computing
        kawkab-mono-font # Monospaced Arabic typeface designed for code and text-editing
        dejavu_fonts # Typeface family based on the Bitstream Vera fonts

        # ============================================================
        # Sans-serif — UI
        # ============================================================
        inter # Typeface specially designed for user interfaces
        roboto # This is a variable version of Roboto intended to be a 1:1 match with the official non-variable release from Google
        fira # Font family including Fira Sans and Fira Mono
        rubik # Rubik Font - is a 5 weight Roman + Italic family
        liberation_ttf # Liberation Fonts, replacements for Times New Roman, Arial, and Courier New
        noto-fonts-cjk-sans # Beautiful and free fonts for CJK languages
        noto-fonts-color-emoji # Color emoji font

        # ============================================================
        # Serif — long-form writing
        # ============================================================
        eb-garamond # Digitization of the Garamond shown on the Egenolff-Berner specimen
        merriweather # Text face designed to be pleasant to read on screens
        lora # Lora Font: well-balanced contemporary serif with roots in calligraphy
        cardo # Large Unicode font specifically designed for the needs of classicists, Biblical scholars, medievalists, and linguists
        amiri # Classical Arabic typeface in Naskh style
        scheherazade # Font designed in a similar style to traditional Naskh typefaces

        # ============================================================
        # Fallback / Unicode coverage
        # ============================================================
        noto-fonts # Beautiful and free fonts for many languages
        unifont # Unicode font for Base Multilingual Plane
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
