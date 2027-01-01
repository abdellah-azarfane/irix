{
  flake.nixosModules.audio = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      # nixpkgs: Lightweight and versatile audio player
      audacious
      # nixpkgs: Plugins for Audacious music player
      audacious-plugins
      # nixpkgs: Featureful ncurses based MPD client inspired by ncmpc
      ncmpcpp
      # nixpkgs: TUI music player client for MPD with album art support via kitty image protocol
      rmpc
      # nixpkgs: Minimalist command line interface to MPD
      mpc
      # nixpkgs: Cross-platform ncurses Spotify client written in Rust, inspired by ncmpc and the likes
      ncspot
      # nixpkgs: Audio effects for PipeWire applications
      easyeffects
      # nixpkgs: PipeWire graph GTK4/Libadwaita GUI
      crosspipe

      # --- Audio Control & Server ---
      # nixpkgs: ALSA, the Advanced Linux Sound Architecture utils
      alsa-utils # ALSA utilities
      # nixpkgs: Pulseaudio command line mixer
      pamixer # Pulseaudio command line mixer
      # nixpkgs: PulseAudio Volume Control
      pavucontrol # GUI audio control
      # nixpkgs: Command-line utility and library for controlling media players that implement MPRIS
      playerctl # Media player control
      # nixpkgs: Modular session / policy manager for PipeWire
      wireplumber # Session manager for pipewire
      # nixpkgs: Server and user space API to deal with multimedia pipelines
      pipewire.jack # pw-jack JACK wrapper for PipeWire (from the pipewire `jack` output)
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
