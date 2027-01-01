{ ... }: {
  flake.nixosModules.lang-javascript = { pkgs, config, ... }: {
    home-manager.users.${config.preferences.user.name} = {
      home.packages = with pkgs; [
        # --- Javascript / Typescript / Runtimes ---
        nodejs # Event-driven I/O framework for the V8 JavaScript engine
        typescript-language-server # Language Server Protocol implementation for TypeScript using tsserver
      ];
    };
  };
}
