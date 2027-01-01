{ ... }: {
  flake.nixosModules.office = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      onlyoffice-desktopeditors # Office suite that combines text, spreadsheet and presentation editors
      libreoffice # Comprehensive, professional-quality productivity suite, a variant of openoffice.org
      markitdown # Python tool for converting files and office documents to Markdown
    ];
  };
}
