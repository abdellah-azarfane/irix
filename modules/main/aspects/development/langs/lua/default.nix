{ ... }: {
  flake.nixosModules.lang-lua = { pkgs, config, lib, ... }: {
    home-manager.users.${config.preferences.user.name} = {
      home.packages = with pkgs; lib.flatten [
        # --- Scripting (Lua) ---
        # nixpkgs: Language server that offers Lua language support
        lua-language-server
        # nixpkgs: Opinionated Lua code formatter
        stylua
      ];
    };
  };
}
