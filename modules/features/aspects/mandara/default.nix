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

      # System-level: package, PAM/polkit/portals/fonts, greeter.
      programs.mandara = {
        enable = true;
        package = mandaraPackage;
        # greeter with the new shell.
        greeter.enable = true;
      };

      # User-level: ~/.config/mandara/config.toml, including hooks.
      # The home-manager module is external, so it has to be imported
      # inside the per-user block -- it isn't a NixOS module, so it can't
      # go in the `imports` list above.
      home-manager.users.${user} = {
        imports = [
          inputs.mandara.homeManagerModules.default
        ];

        programs.mandara = {
          package = mandaraPackage;
          settings = {
            hooks = {
              enabled = true;
              rules = [
                {
                  event = "wallpaper-changed";
                  command = ''sh -c 'wallust run "$MANDARA_WALLPAPER"' '';
                }
              ];
            };
          };
        };
      };
    };
}
