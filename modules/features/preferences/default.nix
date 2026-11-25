{ self, ... }:
{
  flake.nixosModules.preferences =
    {
      pkgs,
      inputs,
      lib,
      ...
    }:
    {
      preferences = {
        user.name = "abosafiya";
        apps = {
          browser = "zen-beta";
          editor = "emacsclient -c -a \"\" %s";
          terminal = "kitty";
          imageViewer = "imv";
          videoPlayer = "mpv";
          audioPlayer = "mpv";
          pdfViewer = "zathura";
          wm = "niri";
          pager = "less";
        };

        autostart = [
          # SCripts
        ];

        keymap = {
          "SUPER + v".exec = "${pkgs.alsa-utils}/bin/amixer sset Capture toggle";
          "SUPER + d"."s".package = pkgs.pwvucontrol;
          "SUPER + d"."p".package =
            inputs.zen-browser-flake.packages.${pkgs.stdenv.hostPlatform.system}.default;
          "SUPER + d"."y".package = pkgs.yazi;
        };
        monitors = {
          "eDP-1" = {
            primary = true;
            width = 1980;
            height = 1080;
            refreshRate = 144.0;
            scale = 1.0;
            x = 0;
            y = 0;
          };
          "DP-1" = {
            primary = false;
            width = 1600;
            height = 900;
            scale = 1.0;
            refreshRate = 75.0;
            x = 1920;
            y = 0;
          };
          "HDMI-A-1" = {
            primary = false;
            width = 1920;
            height = 1080;
            scale = 1.0;
            refreshRate = 60.0;
            x = 3520;
            y = 0;
          };
        };
      };
    };
}
