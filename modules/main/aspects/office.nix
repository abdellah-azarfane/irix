{ ... }: {
  flake.nixosModules.office = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      # nixpkgs: Office suite that combines text, spreadsheet and presentation editors
      onlyoffice-desktopeditors
      # nixpkgs: Comprehensive, professional-quality productivity suite, a variant of openoffice.org
      libreoffice
      # nixpkgs: Python tool for converting files and office documents to Markdown
      markitdown
    ];
  };
}
