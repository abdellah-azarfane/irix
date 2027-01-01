{
  flake.nixosModules.virt =
    {
      pkgs,
      config,
      lib,
      ...
    }:
    let
      user = config.preferences.user.name;
    in
    {
      environment.systemPackages = with pkgs; [
        winbox # Graphical configuration utility for RouterOS-based devices
        winboat # Run Windows apps on Linux with seamless integration
        remmina # Remote desktop client written in GTK
        devenv # Fast, Declarative, Reproducible, and Composable Developer Environments

        # Supports both 32-bit and 64-bit Windows apps (WoW64)
        wineWow64Packages.waylandFull # Open Source implementation of the Windows API on top of X, OpenGL, and Unix

        # Essential for installing missing DLLs, fonts, .NET, VC++ runtimes, and VB6
        winetricks # Script to install DLLs needed to work around problems in Wine

        # Utility tools often needed by Windows installers & winetricks
        cabextract # Free Software for extracting Microsoft cabinet files
        # --- QEMU/KVM & Passthrough ---
        virt-manager # Desktop user interface for managing virtual machines

        # --- Kubernetes TUI ---
        k9s # Kubernetes CLI To Manage Your Clusters In Style
        cabextract # Free Software for extracting Microsoft cabinet files
        # --- Docker TUI ---
        lazydocker # Simple terminal UI for both docker and docker-compose
        docker-compose # Docker CLI plugin to define and run multi-container applications with Docker
      ];

      # Ensure graphics drivers are actually enabled
      hardware.graphics.enable = lib.mkDefault true;
      users.users.${user}.extraGroups = [
        "libvirtd"
        "kvm"
      ];

      services.zerotierone.enable = true;
      virtualisation.docker = {
        enable = true;
        autoPrune.enable = true;
        enableOnBoot = true;
      };

      virtualisation.waydroid = {
        enable = true;
        package = pkgs.waydroid-nftables;
      };
      networking.firewall.trustedInterfaces = [ "waydroid0" ];
      # --- EXPANDED LIBVIRTD CONFIGURATION ---
      virtualisation.libvirtd = {
        enable = true;

        qemu = {
          package = pkgs.qemu_kvm;
          runAsRoot = true;
        };

      };
    };
}
