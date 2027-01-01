{
  flake.nixosModules.audio = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      audacious # Lightweight and versatile audio player
      audacious-plugins # Plugins for Audacious music player
      ncmpcpp # Featureful ncurses based MPD client inspired by ncmpc
      rmpc # TUI music player client for MPD with album art support via kitty image protocol
      mpc # Minimalist command line interface to MPD
      ncspot # Cross-platform ncurses Spotify client written in Rust, inspired by ncmpc and the likes
      easyeffects # Audio effects for PipeWire applications
      crosspipe # PipeWire graph GTK4/Libadwaita GUI

      # --- Audio Editing ---
      audacity # Sound editor with graphical UI

      # --- Audio Control & Server ---
      alsa-utils # ALSA, the Advanced Linux Sound Architecture utils
      pamixer # Pulseaudio command line mixer
      pavucontrol # PulseAudio Volume Control
      playerctl # Command-line utility and library for controlling media players that implement MPRIS
      wireplumber # Modular session / policy manager for PipeWire
      pipewire.jack # Server and user space API to deal with multimedia pipelines
    ];

    services.mpd = {
      enable = true;
      user = "abosafiya";
      startWhenNeeded = true;
      settings = {
        music_directory = "/home/abosafiya/hear";
        bind_to_address = "127.0.0.1";
        audio_output = [
          {
            type = "pipewire";
            name = "PipeWire Sound Server";
          }
        ];
      };
    };

    systemd.services.mpd.environment = {
      XDG_RUNTIME_DIR = "/run/user/1000";
    };
  };
}
