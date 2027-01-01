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

        extra-trusted-public-keys = [

        ];

        substituters = [
          "https://cache.nixos-cuda.org"
          "https://cache.nixos.org"
          "https://niri.cachix.org"
          "https://cache.xinux.uz"
          "https://cache.lantian.pub/lantian"
          "https://mandara.cachix.org"
          "https://artcraft-nix.cachix.org"
        ];
        trusted-public-keys = [
          "cache.nixos-cuda.org:74DUi4Ye579gUqzH4ziL9IyiJBlDpMRn9MBN8oNan9M="
          "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY="
          "niri.cachix.org-1:Wv0OmO7PsuocRKzfDoJ3mulSl7Z6oezYhGhR+3W2964="
          "cache.xinux.uz:BXCrtqejFjWzWEB9YuGB7X2MV4ttBur1N8BkwQRdH+0="
          "lantian:WVGO7vsRMSEN+h7Lp7kv6SAmrkEXgUGbbXm7jMDjBuQ="
          "mandara.cachix.org-1:oOp26vScHzVwCDKAGScpvgPFE8r06UQpDyCdA5u1gh8="
          "artcraft-nix.cachix.org-1:v9VqEk5AUclIqU2uaeWTNZOse05p4z2Lq7TJjiu7jM0="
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
          coreutils # GNU Core Utilities
          util-linux # Set of system utilities for Linux
          pkg-config # Tool that allows packages to find out information about other packages (wrapper script)
          binutils # Tools for manipulating binaries (linker, assembler, etc.) (wrapper script)

          # --- Hardware Information Tools ---
          hwinfo # Hardware detection tool from openSUSE
          dmidecode # Tool that reads information about your system's hardware from the BIOS
          inxi # Full featured CLI system information tool
          lshw # Provide detailed information on the hardware configuration of the machine
          pciutils # Collection of programs for inspecting and manipulating configuration of PCI devices
          read-edid # Tool for reading and parsing EDID data from monitors
          smartmontools # Tools for monitoring the health of hard drives
          upower # D-Bus service for power management
          usbutils # Tools for working with USB devices, such as lsusb
          evtest # Simple tool for input event debugging
          libinput # Handles input devices in Wayland compositors and provides a generic X.Org input driver
          acpi # Show battery status and other ACPI information
          xev # X event monitor
          piper # GTK frontend for ratbagd mouse config daemon

          # --- Display, Wayland & Clipboard Utilities ---
          xwayland-satellite # Xwayland outside your Wayland compositor
          brightnessctl # This program allows you read and control device brightness
          wdisplays # Graphical application for configuring displays in Wayland compositors
          wlsunset # Day/night gamma adjustments for Wayland
          grim # Grab images from a Wayland compositor
          satty # Screenshot annotation tool inspired by Swappy and Flameshot
          slurp # Select a region in a Wayland compositor
          wl-clipboard # Command-line copy/paste utilities for Wayland
          gvfs # Virtual Filesystem support library
        ])
        ++ lib.optionals (pkgs.stdenv.hostPlatform.system == "x86_64-linux") [
          pkgs.bs-manager # Your Beat Saber Assistant
        ];

      home-manager.users.${config.preferences.user.name} = {
        home.packages = [ pkgs.desktop-file-utils ]; # Command line utilities for working with .desktop files
      };
    };
}
