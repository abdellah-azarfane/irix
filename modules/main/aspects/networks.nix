{
  flake.nixosModules.networks = { pkgs, config, ... }: {
    environment.systemPackages = with pkgs; [
      # --- Network Packages ---
      networkmanager # Network configuration and management tool
      networkmanagerapplet # NetworkManager control applet for GNOME
      wireguard-tools # Tools for the WireGuard secure network tunnel
      openresolv # Program to manage /etc/resolv.conf
      blueman # GTK-based Bluetooth Manager
      bluez # Official Linux Bluetooth protocol stack
      bluez-tools # Set of tools to manage bluetooth devices for linux
      wget # Tool for retrieving files using HTTP, HTTPS, and FTP
      nmap # Free and open source utility for network discovery and security auditing
      xh # Friendly and fast tool for sending HTTP requests
      doggo # Command-line DNS Client for Humans. Written in Golang
      # termshark # Terminal UI for tshark/Wireshark
      trippy # Network diagnostic tool
    ];

    home-manager.users.${config.preferences.user.name} = {
      home.packages = [ pkgs.socat ]; # Utility for bidirectional data transfer between two independent data channels
    };
  };
}
