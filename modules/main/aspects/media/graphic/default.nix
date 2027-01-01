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
        # nixpkgs: Library and command-line utility to manage image metadata
        exiv2 # Excellent, lightweight CLI tool for reading/writing image metadata
        #  handbrake
        # nixpkgs: Vector graphics editor
        inkscape
        # nixpkgs: General-purpose media player, fork of MPlayer and mplayer2
        mpv
        # nixpkgs: Feature-rich command-line audio/video downloader
        yt-dlp
        # nixpkgs: Command line image viewer for tiling window managers
        imv
      ];

      home-manager.users.${user} = {
        home.packages = with pkgs; [
          # --- visuals ---
          # nixpkgs: Small library to render SVG images to Cairo surfaces
          librsvg # Small library to render SVG images to Cairo surfaces
          # nixpkgs: Lightweight video thumbnailer
          ffmpegthumbnailer # For video previews
          # nixpkgs: Complete, cross-platform solution to record, convert and stream audio and video
          ffmpeg-full # For video previews
          # nixpkgs: Software suite to create, edit, compose, or convert bitmap images
          imagemagick # Image manipulation toolkit
          # nixpkgs: Tools and library for the WebP image format
          libwebp # Tools for WebP images
          # nixpkgs: Drop in replacement for ueberzug written in C++
          ueberzugpp # Write images on terminal on wayland (kitty, etc)
        ];

        xdg.configFile = {
          "imv/config".source = ./imv/config;
        };
      };
    };
}
