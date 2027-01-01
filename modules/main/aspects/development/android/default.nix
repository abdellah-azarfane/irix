{
 flake.nixosModules.android = { pkgs, ... }: {
  environment.systemPackages = with pkgs; [
    # nixpkgs: Android SDK platform tools
    android-tools
    # nixpkgs: Display and control Android devices over USB or TCP/IP
    scrcpy
  ];
  };
}
