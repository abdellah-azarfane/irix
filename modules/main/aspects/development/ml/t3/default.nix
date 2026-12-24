{
  flake.nixosModules.t3 =
    { pkgs, ... }:
    {
      environment.systemPackages = with pkgs; [
        t3code
      ];
    };
}
