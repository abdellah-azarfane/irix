{
  flake.nixosModules.t3 =
    { pkgs, ... }:
    {
      environment.systemPackages = with pkgs; [
        # nixpkgs: Minimal web GUI for coding agents
        t3code
        # nixpkgs: AI coding agent built for the terminal
        opencode
        # nixpkgs: Use GPT-4(V), Gemini, LocalAI, Ollama and other LLMs in the terminal
        aichat
        # nixpkgs: Lightweight coding agent that runs in your terminal
        codex
        # nixpkgs: Google's Go-based terminal user interface (TUI) agent client
        antigravity-cli
        # nixpkgs: Coding agent for complex coding workstreams
        muse-code
        # nixpkgs: Coding agent CLI with read, bash, edit, write tools and session management
        pi-coding-agent
      ];
    };
}
