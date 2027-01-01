{
 flake.nixosModules.android = { pkgs, ... }: {
  environment.systemPackages = with pkgs; [
    android-tools # Android SDK platform tools
    scrcpy # Display and control Android devices over USB or TCP/IP
  ];
  };
}
