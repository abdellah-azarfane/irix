{
  flake.nixosModules.mandara =
    {
      inputs,
      config,
      pkgs,
      ...
    }:
    {
      imports = [
        inputs.mandara.nixosModules.default
      ];

      programs.mandara = {
        enable = true;
        package = inputs.mandara.packages.${pkgs.system}.default;
        # greeter with the new shell.
        greeter.enable = true;
      };
    };
}
