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
        # --- Raster & Photo Editing ---
        photocraft # Open-source, native image editor with layered PSD/PSB support
        lightcraft # Photo library and raw development, a native Lightroom-style editor
        exiv2 # Library and command-line utility to manage image metadata
        #  handbrake
        # --- Vector Illustration ---
        inkscape # Vector graphics editor
        vectorcraft # Vector illustration, a native Illustrator-style editor for SVG and PDF
        mpv # General-purpose media player, fork of MPlayer and mplayer2
        yt-dlp # Feature-rich command-line audio/video downloader
        imv # Command line image viewer for tiling window managers

        # --- Video Editing & Motion Graphics ---
        filmcraft # Video editing, color and sound, a native Premiere Pro-style editor
        effectcraft # Motion graphics and visual effects, a native After Effects-style compositor

        # --- CAD (2D drafting & 3D parametric) ---
        cadcraft # 2D drafting app for DXF and DWG drawings
        freecad # General purpose Open Source 3D CAD/MCAD/CAx/CAE/PLM modeler
      ];

      home-manager.users.${user} = {
        home.packages = with pkgs; [
          # --- visuals ---
          librsvg # Small library to render SVG images to Cairo surfaces
          ffmpegthumbnailer # Lightweight video thumbnailer
          ffmpeg-full # Complete, cross-platform solution to record, convert and stream audio and video
          imagemagick # Software suite to create, edit, compose, or convert bitmap images
          libwebp # Tools and library for the WebP image format
          ueberzugpp # Drop in replacement for ueberzug written in C++
        ];

        xdg.configFile = {
          "imv/config".source = ./imv/config;
        };
      };
    };
}
