{
  flake.nixosModules.t3 =
    { pkgs, ... }:
    {
      environment.systemPackages = with pkgs; [
        t3code
        opencode
        aichat
        codex
        antigravity-cli
        muse-code
        pi-coding-agent
      ];
    };
}
