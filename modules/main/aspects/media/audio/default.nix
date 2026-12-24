{
  flake.nixosModules.audio = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      audacious
      audacious-plugins
      ncmpcpp
      rmpc
      mpc
      ncspot
      easyeffects
      crosspipe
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
