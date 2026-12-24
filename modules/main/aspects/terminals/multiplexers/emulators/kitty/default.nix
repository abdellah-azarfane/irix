{ ... }:
{
  flake.nixosModules.kitty =
    {
      pkgs,
      config,
      lib,
      ...
    }:
    let
      user = config.preferences.user.name;
    in
    {
      home-manager.users.${user} = {
        programs.kitty = {
          enable = true;

          # Force Intel Iris Xe iGPU so Kitty never wakes the RTX 4060M on launch
          package = pkgs.symlinkJoin {
            name = "kitty-igpu";
            paths = [ pkgs.kitty ];
            nativeBuildInputs = [ pkgs.makeWrapper ];
            postBuild = ''
              wrapProgram $out/bin/kitty \
                --set __EGL_VENDOR_LIBRARY_FILENAMES /run/opengl-driver/share/glvnd/egl_vendor.d/50_mesa.json
            '';
          };

          font = {
            name = "JetBrainsMono Nerd Font";
            size = 15;
          };

          settings = {
            # Match Kitty's adjust-cell-height = "8%"
            modify_font = "cell_height 108%";

            # Window Layout & Decoration (matches 14x12 padding & server decorations)
            window_padding_width = "12 14";
            hide_window_decorations = false;
            linux_display_server = "wayland";

            # Visuals (matches 0.85 opacity & blur)
            background_opacity = "0.85";
            background_blur = 1;

            # Cursor & Mouse Behavior
            cursor_shape = "block";
            cursor_blink_interval = 0;
            mouse_hide_wait = "-1.0";

            # Clipboard & Session
            copy_on_select = "clipboard";
            confirm_os_window_close = 0;
            enable_audio_bell = false;

            # Allow Wallust to live-reload colors via SIGUSR1
            allow_remote_control = "socket-only";
            listen_on = "unix:/tmp/kitty";
          };

          keybindings = {
            "ctrl+v" = "paste_from_clipboard";
          };

          # Include Wallust's generated color file dynamically + explicit
          # unicode -> font mappings (Arabic -> Kawkab Mono, math -> JuliaMono)
          extraConfig = ''
            # Arabic Unicode blocks -> Kawkab Mono (the Arabic-capable family,
            # so Kitty no longer falls back to the JuliaMono math font)
            symbol_map U+0600-U+06FF,U+0750-U+077F,U+08A0-U+08FF,U+FB50-U+FDFF,U+FE70-U+FEFF Kawkab Mono

            # Math operators -> JuliaMono
            symbol_map U+2200-U+22FF,U+27C0-U+27EF,U+2980-U+29FF JuliaMono

            # Include Wallust's generated color file dynamically
            include /home/${user}/.config/kitty/themes/wallust.conf
          '';
        };

        # Ensure directory exists so Wallust doesn't fail on first write
        xdg.configFile."kitty/themes/.keep".text = "";
      };
    };
}
