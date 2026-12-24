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
        winbox
        winboat
        remmina
        devenv

        # Supports both 32-bit and 64-bit Windows apps (WoW64)
        wineWow64Packages.waylandFull

        # Essential for installing missing DLLs, fonts, .NET, VC++ runtimes, and VB6
        winetricks

        # Utility tools often needed by Windows installers & winetricks
        cabextract
        # --- QEMU/KVM & Passthrough ---
        virt-manager # ADDED: To create and manage the VM

        # --- Kubernetes TUI ---
        k9s # Kubernetes TUI management
        cabextract
        # --- Docker TUI ---
        lazydocker # Docker management TUI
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
