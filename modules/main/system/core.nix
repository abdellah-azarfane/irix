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
          # --- Nix --
          nixd # Nix language server (newer)
          nixfmt # Official formatter
          statix # Nix linter
          manix # Nix manual in the terminal
          nix-inspect
          #    nix-du # Disk usage analyzer for nix store
          nix-melt # Ranger-like flake.lock viewer
          nix-output-monitor # Better nix build output
          nix-prefetch-github # Prefetch sources from github. Useful for computing commit hashes.
          nix-search # Search nix packages
          nix-tree # Explore nix store
          nix-update # Update nix package versions

          # --- Core System Utilities ---
          coreutils # Basic GNU tools
          util-linux # Includes lscpu
          pkg-config
          enchant.dev

          # --- Version Control ---
          hwinfo # Hardware detection tool from openSUSE

          # --- Hardware Information Tools ---
          dmidecode # System hardware details
          inxi # My swiss army knife
          lshw # List hardware
          pciutils # lspci
          read-edid # EDID information
          smartmontools # S.M.A.R.T. monitoring
          upower # D-Bus service for power management
          usbutils # lsusb
          evtest # Live-test keyboards
          libinput # Handle inputs in Wayland

          # --- Audio Tools ---
          alsa-utils # ALSA utilities

          # --- Hardware Testing ---
          stress # Perform stress tests on CPU
        ])
        ++ lib.optionals (pkgs.stdenv.hostPlatform.system == "x86_64-linux") [
          pkgs.bs-manager
        ];
    };
}
