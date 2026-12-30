{
  flake.nixosModules.unfree =
    { lib, ... }:
    {

      nixpkgs.config = {
        # Only allow specific unfree packages (by pname/lib.getName).
        allowUnfreePredicate =
          pkg:
          builtins.elem (lib.getName pkg) [

            # --- Core system / GPU drivers (NVIDIA) ---
            "nvidia-x11" # NVIDIA driver (hardware.nvidia.package)
            "nvidia-settings" # NVIDIA settings app (hardware.nvidia.nvidiaSettings)

            # --- CUDA (required for services.ollama acceleration = "cuda" / ollama-cuda) ---
            "cuda_cudart"
            "cuda_nvcc"
            "cuda_nvrtc"
            "cuda_crt"
            "libcublas"
            "cuda_nvml_dev"
            "libnvvm"
            "cccl"

            # --- Desktop/apps (actually used in config) ---
            "rar" # archive support (files/search)
            "winbox" # MikroTik Winbox (development/virtua)
            "steam-unwrapped" # Steam runtime (gaming)
            "steam" # Steam client (gaming)
            "stirling-pdf-desktop" # PDF tool (docs)
            "zsh-abbr" # zsh abbreviation plugin (terminals/zsh)
            "copilot-language-server" # Copilot LSP (development/ml/copilot)
            "antigravity-cli" # Antigravity CLI (development/ml/t3)
            "muse-code" # Muse Code (development/ml/t3)

            # --- Hardware firmware (kept; enable only when matching hardware is used) ---
            "broadcom-bt-firmware"
            "b43-firmware"
            "xone-dongle-firmware"
            "facetimehd-calibration"
            "facetimehd-firmware"
          ];

        # No permitted insecure packages currently required.
        permittedInsecurePackages = [ ];
      };
    };
}
