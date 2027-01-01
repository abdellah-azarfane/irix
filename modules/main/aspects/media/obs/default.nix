{
  flake.nixosModules.obs =
    { pkgs, inputs, ... }:

    let
      obsBase = pkgs.wrapOBS {
        plugins = with pkgs.obs-studio-plugins; [
          obs-pipewire-audio-capture # For PipeWire audio capture
          obs-vkcapture # For Vulkan screen capture
          obs-multi-rtmp # For multi RTMP output
          obs-backgroundremoval # For background removal
          # obs-move-transition # For move transition
        ];
      };

      obsWrapped = inputs.wrapper-modules.lib.wrapPackage {
        inherit pkgs;
        package = obsBase;
        env.LD_LIBRARY_PATH = "/run/opengl-driver/lib"; # for nvidia and nixos i hate this
        env.OBS_USE_EGL = "1";
      };
    in
    {
      environment.systemPackages = [
        # nixpkgs: Free and open source software for video recording and live streaming
        obsWrapped
        # nixpkgs: Screen recorder that has minimal impact on system performance by recording a window using the GPU only
        pkgs.gpu-screen-recorder
      ];
    };
}
