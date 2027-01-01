{ ... }: {
  flake.nixosModules.lang-lua = { pkgs, config, lib, ... }: {
    home-manager.users.${config.preferences.user.name} = {
      home.packages = with pkgs; lib.flatten [
        # --- Scripting (Lua) ---
        lua-language-server # Language server that offers Lua language support
        stylua # Opinionated Lua code formatter
      ];
    };
  };
}
