{...}: {
  flake.nixosModules.social = {pkgs, ...}: {
      environment.systemPackages = with pkgs; [
        # nixpkgs: Open source cross-platform alternative to AirDrop
        localsend
        # nixpkgs: Fast, light and extensible chat client
        weechat
        # nixpkgs: Alternative Discord client with Vencord built-in
        vesktop
        # nixpkgs: Email client for your terminal
        aerc
        # nixpkgs: Full-featured e-mail client
        thunderbird
      ];
    };
}
