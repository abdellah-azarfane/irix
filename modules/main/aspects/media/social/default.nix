{...}: {
  flake.nixosModules.social = {pkgs, ...}: {
      environment.systemPackages = with pkgs; [
        localsend # Open source cross-platform alternative to AirDrop
        weechat # Fast, light and extensible chat client
        vesktop # Alternative Discord client with Vencord built-in
        aerc # Email client for your terminal
        thunderbird # Full-featured e-mail client
      ];
    };
}
