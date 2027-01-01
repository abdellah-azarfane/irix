{ ... }: {
  flake.nixosModules.lang-javascript = { pkgs, config, ... }: {
    home-manager.users.${config.preferences.user.name} = {
      home.packages = with pkgs; [
        # --- Javascript / Typescript / Runtimes ---
        # nixpkgs: Event-driven I/O framework for the V8 JavaScript engine
        nodejs
        # nixpkgs: Language Server Protocol implementation for TypeScript using tsserver
        typescript-language-server
      ];
    };
  };
}
