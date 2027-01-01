{
  flake.nixosModules.t3 =
    { pkgs, ... }:
    {
      environment.systemPackages = with pkgs; [
        t3code # Minimal web GUI for coding agents
        opencode # AI coding agent built for the terminal
        aichat # Use GPT-4(V), Gemini, LocalAI, Ollama and other LLMs in the terminal
        codex # Lightweight coding agent that runs in your terminal
        antigravity-cli # Google's Go-based terminal user interface (TUI) agent client
        muse-code # Coding agent for complex coding workstreams
        pi-coding-agent # Coding agent CLI with read, bash, edit, write tools and session management
      ];
    };
}
