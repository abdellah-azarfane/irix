{
  flake.nixosModules.productivity = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      maxima # Computer algebra system
      wxmaxima # Cross platform GUI for the computer algebra system Maxima
      codeblocksFull # Open source, cross platform, free C, C++ and Fortran IDE
      gnuplot # Portable command-line driven graphing utility for many platforms
      calcure # Modern TUI calendar and task manager with minimal and customizable UI
      drawio # Desktop version of draw.io for creating diagrams
      #      taskwarrior3
      pomodoro # Simple CLI pomodoro timer using desktop notifications written in Rust
      blanket # Listen to different sounds
      yad # GUI dialog tool for shell scripts
    ];
  };
}
