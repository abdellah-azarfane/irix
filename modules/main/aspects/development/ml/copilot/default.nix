{ inputs, ... }: {

  flake.nixosModules.copilot = { config, lib, pkgs, ... }: {
        home-manager.users.${config.preferences.user.name} = {
        home.packages = with pkgs; [
            # nixpkgs: Use GitHub Copilot with any editor or IDE via the Language Server Protocol
            copilot-language-server
          ];
        };
    };
}
