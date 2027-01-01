{
  flake.nixosModules.graphic =
    {
      pkgs,
      config,
      ...
    }:
    let
      user = config.preferences.user.name;
    in
    {
      environment.systemPackages = with pkgs; [
        exiv2 # Excellent, lightweight CLI tool for reading/writing image metadata
        #  handbrake
        inkscape
        mpv
        yt-dlp
        imv
      ];

      home-manager.users.${user} = {
        home.packages = with pkgs; [
          # --- visuals ---
          librsvg # Small library to render SVG images to Cairo surfaces
          ffmpegthumbnailer # For video previews
          ffmpeg-full # For video previews
          imagemagick # Image manipulation toolkit
          libwebp # Tools for WebP images
          ueberzugpp # Write images on terminal on wayland (kitty, etc)
        ];

        xdg.configFile = {
          "imv/config".source = ./imv/config;
        };
      };
    };
}
