{
  inputs,
  self,
  lib,
  ...
}:
{
  flake.nixosModules.zsh =
    { pkgs, config, ... }:
    let
      user = config.preferences.user.name;
      myAliases = self.lib.mkShellAliases { inherit pkgs lib; };
      zshInit = self.lib.mkZshShellInit { inherit pkgs lib; };
    in
    {
      programs.zsh.enable = true;
      home-manager.users.${user}.programs.zsh = {
        enable = true;
        enableCompletion = true;
        autosuggestion.enable = true;
        syntaxHighlighting.enable = true;
        shellAliases = myAliases;

        history = {
          extended = true;
          expireDuplicatesFirst = true;
          ignoreDups = false; # Keep duplicates for better context
          path = "$HOME/.local/share/zsh/zsh_history";
          save = 1000000000;
          size = 1000000000;
          ignoreAllDups = false;
          share = true;
        };
        historySubstringSearch = {
          enable = true;
          searchUpKey = "^[[A";
          searchDownKey = "^[[B";
        };

        envExtra = ''
          export MCFLY_HISTFILE="$HOME/.local/share/mcfly/history.db"
        '';

        initContent = ''
          mkdir -p "$HOME/.local/share/zsh"
          source ${pkgs.zsh-history-substring-search}/share/zsh-history-substring-search/zsh-history-substring-search.zsh
          source ${pkgs.zsh-nix-shell}/share/zsh-nix-shell/nix-shell.plugin.zsh
          source ${pkgs.zsh-abbr}/share/zsh/zsh-abbr/zsh-abbr.plugin.zsh

          bindkey '^[[A' history-substring-search-up
          bindkey '^[[B' history-substring-search-down
          zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'
          zstyle ':completion:*' menu select

          eval "$(${pkgs.mcfly}/bin/mcfly init zsh)"
          eval "$(${pkgs.zoxide}/bin/zoxide init zsh)"
          source <(${pkgs.fzf}/bin/fzf --zsh)
        ''
        + "\n"
        + zshInit;
      };
    };
}
