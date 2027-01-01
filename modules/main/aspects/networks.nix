{
  flake.nixosModules.networks = { pkgs, config, ... }: {
    environment.systemPackages = with pkgs; [
      # --- Network Packages ---
      # nixpkgs: Network configuration and management tool
      networkmanager # Network configuration & management CLI tool
      # nixpkgs: NetworkManager control applet for GNOME
      networkmanagerapplet # GUI for setting up WiFi & Bluetooth
      # nixpkgs: Tools for the WireGuard secure network tunnel
      wireguard-tools # Tools for the WireGuard secure network tunnel
      # nixpkgs: Program to manage /etc/resolv.conf
      openresolv # Tool to interact with resolv.conf
      # nixpkgs: GTK-based Bluetooth Manager
      blueman # GUI bluetooth manager
      # nixpkgs: Official Linux Bluetooth protocol stack
      bluez # Official linux protocol bluetooth stack
      # nixpkgs: Set of tools to manage bluetooth devices for linux
      bluez-tools # Set of tools to manage bluetooth devices for linux
      # nixpkgs: Tool for retrieving files using HTTP, HTTPS, and FTP
      wget # Web file downloader
      # nixpkgs: Free and open source utility for network discovery and security auditing
      nmap # Advanced network scanner and security auditing tool
      # nixpkgs: Friendly and fast tool for sending HTTP requests
      xh # A better curl
      # nixpkgs: Command-line DNS Client for Humans. Written in Golang
      doggo # Command line dns client
      # termshark # Terminal UI for tshark/Wireshark
      # nixpkgs: Network diagnostic tool
      trippy # Network diagnostic tool like mtr with TUI
    ];

    home-manager.users.${config.preferences.user.name} = {
      # nixpkgs: Utility for bidirectional data transfer between two independent data channels
      home.packages = [ pkgs.socat ];
    };
  };
}
