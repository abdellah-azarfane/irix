{
  lib,
  inputs,
  self,
  ...
}: {
  perSystem = {
    pkgs,
    self',
    ...
  }: {
    # My whole desktop in one package, includes kityy terminal
    packages.desktop =
      (inputs."wrapper-modules".wrappers.niri.apply ({config, ...}: {
        inherit pkgs;
        env = {
          EDITOR = lib.getExe inputs.my-neovim.packages.${pkgs.stdenv.hostPlatform.system}.default;
        };
      })).wrapper;

    packages.nix-check-bin = pkgs.writeShellApplication {
      name = "nix-check-bin";
      text = ''
        $EDITOR "$(nix build "$1" --no-link --print-out-paths)/bin"
      '';
    };
  };
}
