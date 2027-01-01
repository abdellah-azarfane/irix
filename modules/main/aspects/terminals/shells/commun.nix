{ self, lib, ... }: let
  mkShellAliasesLib = { pkgs, lib }: let
    inherit (lib) getExe;
    selfpkgs = self.packages.${pkgs.stdenv.hostPlatform.system};
  in {
    # Navigation
    c = "clear";
    ".." = "cd ..";
    "..." = "cd ../..";
    "...." = "cd ../../..";
    md = "mkdir -p";

    # Files and viewing
    ls = "${getExe pkgs.eza} --all --color=auto --classify --group-directories-first --sort=newest --icons";
    l = "${getExe pkgs.eza} --all --long --git --header --color=auto --group-directories-first --classify --color-scale=all --sort=newest --icons=auto --octal-permissions";
    lt = "${getExe pkgs.eza} --all --tree --level=2 --icons";
    cat = "${getExe pkgs.bat} --paging=never";
    more = "${getExe pkgs.bat} --paging=always";
    y = "${getExe pkgs.yazi}";
    #v = "${getExe }";
    #nv = "${getExe }";
    lg = "${getExe pkgs.lazygit}";

    # Git
    g = "${getExe pkgs.git}";
    ga = "${getExe pkgs.git} add";
    gaa = "${getExe pkgs.git} add --all";
    gc = "${getExe pkgs.git} commit";
    gca = "${getExe pkgs.git} commit --amend";
    gco = "${getExe pkgs.git} checkout";
    gd = "${getExe pkgs.git} diff";
    gds = "${getExe pkgs.git} diff --staged";
    gl = "${getExe pkgs.git} log --oneline --graph --decorate --all";
    gp = "${getExe pkgs.git} push";
    gpl = "${getExe pkgs.git} pull --rebase";
    gs = "${getExe pkgs.git} status";

    # Nix
    n = "nix";
    nr = "nix run";
    nd = "nix develop";
    nf = "nix fmt";
    nfc = "nix flake check";
    nfu = "nix flake update";
    nsp = "nix search nixpkgs";
    nhs = "${getExe pkgs.nh} search";
    nrb = "sudo nixos-rebuild boot --flake .#main";
    nrs = "sudo nixos-rebuild switch --flake .#main";
    nrt = "sudo nixos-rebuild test --flake .#main";

    # Cargo
    cr = "${getExe pkgs.cargo}";
    crb = "${getExe pkgs.cargo} build";
    crt = "${getExe pkgs.cargo} test";
    crc = "${getExe pkgs.cargo} check";

    # Process and system helpers
    psg = "ps aux | grep";
    ports = "ss -tulpn";
    du1 = "du -h --max-depth=1";
  };

  mkZshShellInitLib = { pkgs, lib }: ''
    HISTFILE="$HOME/.local/share/zsh/zsh_history"
    MCFLY_HISTFILE="$HOME/.local/share/mcfly/history.db"
    HISTSIZE=10000
    SAVEHIST=10000

    eval "$(${lib.getExe pkgs.zoxide} init zsh)"

    lf() { cd "$(command lf -print-last-dir "$@")"; }

    eval "$(direnv hook zsh)"

    bindkey -v
  '';
in
{
  flake.lib = {
    mkShellAliases = mkShellAliasesLib;
    mkZshShellInit = mkZshShellInitLib;
  };

  flake.nixosModules.shell-common = { pkgs, config, lib, ... }: let
    user = config.preferences.user.name;
    selfpkgs = self.packages.${pkgs.stdenv.hostPlatform.system};
    myAliases = mkShellAliasesLib { inherit pkgs lib; };
  in {
    home-manager.users.${user} = {
      home.shellAliases = myAliases;

      programs.zoxide.enable = true;
      programs.carapace.enable = true;

      programs.starship = {
        settings = {
          add_newline = true;
          directory.substitutions = {
            "downloads" = " ";
            "pictures" = " ";
          };
        };
      };

      home.packages = (with pkgs; [
        # nixpkgs: Multi-shell completion bridge for carapace
        carapace-bridge
        # nixpkgs: Generator for LS_COLORS with support for multiple color themes
        vivid  # Used for LS_COLORS
        # nixpkgs: Program which generates ASCII pictures of a cow with a message
        cowsay # Generate ASCII pictures using a cow
        # nixpkgs: Simulates the falling characters theme from The Matrix movie
        cmatrix # We all know what this is
        # nixpkgs: Grow bonsai trees in your terminal
        cbonsai
        # nixpkgs: Interactive ASCII name and synonym chart
        ascii # Interactive ASCII name and symbol chart
      ]) ++ lib.optionals (pkgs.stdenv.hostPlatform.isx86) [ pkgs.vial ];
    };
  };
}
