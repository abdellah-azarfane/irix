{ inputs, ... }: {
  flake.nixosModules.core =
    {
      pkgs,
      config,
      lib,
      ...
    }:
    {
      imports = [ inputs.nix-index-database.nixosModules.nix-index ];

      time.timeZone = "Africa/Casablanca";

      i18n = {
        defaultLocale = "en_US.UTF-8";
        supportedLocales = [
          "en_US.UTF-8/UTF-8"
          "ar_MA.UTF-8/UTF-8"
          "fr_FR.UTF-8/UTF-8"
        ];
        extraLocaleSettings = {
          LC_ADDRESS = "ar_MA.UTF-8";
          LC_IDENTIFICATION = "ar_MA.UTF-8";
          LC_MEASUREMENT = "ar_MA.UTF-8";
          LC_MONETARY = "ar_MA.UTF-8";
          LC_NAME = "ar_MA.UTF-8";
          LC_NUMERIC = "ar_MA.UTF-8";
          LC_PAPER = "ar_MA.UTF-8";
          LC_TELEPHONE = "ar_MA.UTF-8";
          LC_TIME = "ar_MA.UTF-8";
        };
      };

      console.keyMap = "us";
      services.xserver.xkb.layout = "us";

      nix.settings = {
        trusted-users = [
          "root"
          "abosafiya"
        ];
        experimental-features = [
          "nix-command"
          "flakes"
        ];
        download-buffer-size = 134217728;
        substituters = [
          "https://cache.nixos-cuda.org"
          "https://cache.nixos.org"
          "https://niri.cachix.org"
          "https://cache.xinux.uz"
          "https://cache.lantian.pub/lantian"
          "https://mandara.cachix.org"
        ];
        trusted-public-keys = [
          "cache.nixos-cuda.org:74DUi4Ye579gUqzH4ziL9IyiJBlDpMRn9MBN8oNan9M="
          "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY="
          "niri.cachix.org-1:Wv0OmO7PsuocRKzfDoJ3mulSl7Z6oezYhGhR+3W2964="
          "cache.xinux.uz:BXCrtqejFjWzWEB9YuGB7X2MV4ttBur1N8BkwQRdH+0="
          "lantian:WVGO7vsRMSEN+h7Lp7kv6SAmrkEXgUGbbXm7jMDjBuQ="
          "mandara.cachix.org-1:oOp26vScHzVwCDKAGScpvgPFE8r06UQpDyCdA5u1gh8="
        ];
      };

      users.users.abosafiya.extraGroups = [
        "video"
        "render"
      ];

      programs.nix-index-database.comma.enable = true;

      programs.direnv = {
        enable = true;
        nix-direnv.enable = true;
      };

      programs.appimage = {
        enable = true;
        binfmt = true;
      };

      programs.kdeconnect = {
        enable = true;
        package = pkgs.kdePackages.kdeconnect-kde;
      };

      # Desktop portals
      # NOTE: Niri requires xdg-desktop-portal-gnome for screencasting (not wlr).
      # The programs.niri module already adds xdg-desktop-portal-gnome and niri-portals.conf.
      xdg.portal = {
        enable = true;
        # wlr.enable = true; # DISABLED: wlr portal doesn't work with Niri
        # CRITICAL: This allows Mandara and GTK4 apps to communicate
        extraPortals = with pkgs; [
          xdg-desktop-portal-gnome
          xdg-desktop-portal-wlr
          xdg-desktop-portal-gtk
          xdg-desktop-portal-termfilechooser # Portal for using TUIs as file pickers
        ];
        config.common.default = [ "gtk" ]; # Force 'gtk' portal for settings
        config.niri = {
          "org.freedesktop.impl.portal.ScreenCast" = [ "gnome" ];
          "org.freedesktop.impl.portal.Screenshot" = [ "gnome" ];
        };
      };
      environment.variables.PKG_CONFIG_PATH = lib.concatStringsSep ":" [
        "/run/current-system/sw/lib/pkgconfig"
        "/etc/profiles/per-user/abosafiya/lib/pkgconfig"
      ];
      nixpkgs.overlays = [
        (final: prev: {
          nix-du = prev.nix-du.overrideAttrs (old: {
            # Test suite shells out to nix-store/nix, which don't exist
            # in the build sandbox → all 15 tests fail. Not a real bug.
            doCheck = false;
          });
        })
      ];

      environment.systemPackages =
        (with pkgs; [
          # --- Core System Utilities ---
          # nixpkgs: GNU Core Utilities
          coreutils # Basic GNU tools
          # nixpkgs: Set of system utilities for Linux
          util-linux # Includes lscpu
          # nixpkgs: Tool that allows packages to find out information about other packages (wrapper script)
          pkg-config
          # nixpkgs: Tools for manipulating binaries (linker, assembler, etc.) (wrapper script)
          binutils # Tools for manipulating binaries

          # --- Hardware Information Tools ---
          # nixpkgs: Hardware detection tool from openSUSE
          hwinfo # Hardware detection tool from openSUSE
          # nixpkgs: Tool that reads information about your system's hardware from the BIOS
          dmidecode # System hardware details
          # nixpkgs: Full featured CLI system information tool
          inxi # My swiss army knife
          # nixpkgs: Provide detailed information on the hardware configuration of the machine
          lshw # List hardware
          # nixpkgs: Collection of programs for inspecting and manipulating configuration of PCI devices
          pciutils # lspci
          # nixpkgs: Tool for reading and parsing EDID data from monitors
          read-edid # EDID information
          # nixpkgs: Tools for monitoring the health of hard drives
          smartmontools # S.M.A.R.T. monitoring
          # nixpkgs: D-Bus service for power management
          upower # D-Bus service for power management
          # nixpkgs: Tools for working with USB devices, such as lsusb
          usbutils # lsusb
          # nixpkgs: Simple tool for input event debugging
          evtest # Live-test keyboards
          # nixpkgs: Handles input devices in Wayland compositors and provides a generic X.Org input driver
          libinput # Handle inputs in Wayland
          # nixpkgs: Show battery status and other ACPI information
          acpi # Battery/temperature info\
          # nixpkgs: X event monitor
          xev
          # nixpkgs: GTK frontend for ratbagd mouse config daemon
          piper

          # --- Display, Wayland & Clipboard Utilities ---
          # nixpkgs: Xwayland outside your Wayland compositor
          xwayland-satellite
          # nixpkgs: This program allows you read and control device brightness
          brightnessctl # Read & control device brightness
          # nixpkgs: Graphical application for configuring displays in Wayland compositors
          wdisplays # GUI for exploring and setting monitor options
          # nixpkgs: Day/night gamma adjustments for Wayland
          wlsunset # Gamma & temperature set for wayland supporting wlr-gamma-control-unstable-v1
          # nixpkgs: Grab images from a Wayland compositor
          grim # Screenshot utility for Wayland
          # nixpkgs: Screenshot annotation tool inspired by Swappy and Flameshot
          satty
          # nixpkgs: Select a region in a Wayland compositor
          slurp # Interactive area selection
          # nixpkgs: Command-line copy/paste utilities for Wayland
          wl-clipboard # Wayland clipboard utilities
          # nixpkgs: Virtual Filesystem support library
          gvfs
        ])
        ++ lib.optionals (pkgs.stdenv.hostPlatform.system == "x86_64-linux") [
          # nixpkgs: Your Beat Saber Assistant
          pkgs.bs-manager
        ];

      home-manager.users.${config.preferences.user.name} = {
        # nixpkgs: Command line utilities for working with .desktop files
        home.packages = [ pkgs.desktop-file-utils ]; # Command line utilities for working with .desktop files
      };
    };
}
