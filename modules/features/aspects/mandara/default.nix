{
  flake.nixosModules.mandara =
    {
      inputs,
      config,
      pkgs,
      ...
    }:
    let
      user = config.preferences.user.name;
      mandaraPackage = inputs.mandara.packages.${pkgs.system}.default;
      wallustPackage = config.home-manager.users.${user}.programs.wallust.package;
    in
    {
      imports = [
        inputs.mandara.nixosModules.default
      ];

      programs.mandara = {
        enable = true;
        package = mandaraPackage;
        # greeter with the new shell.
        greeter.enable = true;
      };

    };
}
