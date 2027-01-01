{ ... }: {
  flake.nixosModules.lang-shell = { pkgs, config, lib, ... }: {
    home-manager.users.${config.preferences.user.name} = {
      home.packages = with pkgs; lib.flatten [
        # --- Shell & Core Scripting ---
        # nixpkgs: Language server for Bash
        bash-language-server
        # nixpkgs: Shell parser and formatter
        shfmt
        # nixpkgs: Shell script analysis tool
        shellcheck
      ];
    };
  };
}
