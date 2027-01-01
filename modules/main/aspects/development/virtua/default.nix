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
        # nixpkgs: Graphical configuration utility for RouterOS-based devices
        winbox
        # nixpkgs: Run Windows apps on Linux with seamless integration
        winboat
        # nixpkgs: Remote desktop client written in GTK
        remmina
        # nixpkgs: Fast, Declarative, Reproducible, and Composable Developer Environments
        devenv

        # Supports both 32-bit and 64-bit Windows apps (WoW64)
        # nixpkgs: Open Source implementation of the Windows API on top of X, OpenGL, and Unix
        wineWow64Packages.waylandFull

        # Essential for installing missing DLLs, fonts, .NET, VC++ runtimes, and VB6
        # nixpkgs: Script to install DLLs needed to work around problems in Wine
        winetricks

        # Utility tools often needed by Windows installers & winetricks
        # nixpkgs: Free Software for extracting Microsoft cabinet files
        cabextract
        # --- QEMU/KVM & Passthrough ---
        # nixpkgs: Desktop user interface for managing virtual machines
        virt-manager # ADDED: To create and manage the VM

        # --- Kubernetes TUI ---
        # nixpkgs: Kubernetes CLI To Manage Your Clusters In Style
        k9s # Kubernetes TUI management
        # nixpkgs: Free Software for extracting Microsoft cabinet files
        cabextract
        # --- Docker TUI ---
        # nixpkgs: Simple terminal UI for both docker and docker-compose
        lazydocker # Docker management TUI
        # nixpkgs: Docker CLI plugin to define and run multi-container applications with Docker
        docker-compose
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
