{ inputs, ... }: {

  flake.nixosModules.opencode = { config, lib, pkgs, ... }: {
        home-manager.users.${config.preferences.user.name} = {
          programs.opencode = {
            enable = true;

          };
        };
    };
}
