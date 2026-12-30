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
      mandaraPackage = inputs.mandara.packages.${pkgs.stdenv.hostPlatform.system}.default;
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

        # Keep the hook script as a real file and reference it from config.
        xdg.configFile."mandara/hooks/wallpaper-changed.sh" = {
          executable = true;
          text = builtins.readFile ./wallpaper-changed.sh;
        };

        programs.mandara = {
          # enable = true;
          package = mandaraPackage;
          # Mirror of the live Studio config (~/.config/mandara/config.toml),
          # so rebuilds keep your customizations.
          #  settings = builtins.fromTOML (builtins.readFile ./config.toml);
        };
      };
    };
}
