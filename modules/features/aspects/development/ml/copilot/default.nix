{ inputs, ... }: {

  flake.nixosModules.copilot = { config, lib, pkgs, ... }: {
        home-manager.users.${config.preferences.user.name} = {
        home.packages = with pkgs; [
            copilot-language-server
          ];
        };
    };
}
