{
  flake.nixosModules.unfree = { lib, config, ... }: {

    nixpkgs.config = {
      # Only allow specific unfree packages
      allowUnfreePredicate =
        pkg:
        builtins.elem (lib.getName pkg) [

          # --- Core System & Drivers ---
          "nvidia-x11"
          "nvidia-settings"

          # Required strictly because of native services.ollama.acceleration = "cuda";
          "cuda_cudart"
          "cuda_nvcc"
          "cuda_nvrtc"
          "cuda_cccl"
          "cuda_crt"
          "libcublas"
          "cuda_nvml_dev"

          # --- Utilities ---
          "rar"
          "winbox"
          "steam-unwrapped"
          "steam"
          "epic-games-launcher"
          "symbola"
          "staruml"
          "lsfg-vk"
          "lsfg-vk-ui"
          "antigravity-ide"
          "stirling-pdf-desktop"
          "libnvvm"
          "cccl"
          "zsh-abbr"

          # ------ AI ------
          "copilot-language-server"
          "antigravity-cli"
          "muse-code"

          # --- Hardware Firmware (Required if enabling these chips) ---
          "broadcom-bt-firmware"
          "b43-firmware"
          "xone-dongle-firmware"
          "facetimehd-calibration"
          "facetimehd-firmware"
        ];

      permittedInsecurePackages = [
        "electron-40.10.5"
        "pnpm-10.34.0"
        "pnpm-10.29.2"
      ];
    };
  };
}
