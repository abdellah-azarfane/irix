{
  flake.nixosModules.productivity = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      # nixpkgs: Computer algebra system
      maxima
      # nixpkgs: Cross platform GUI for the computer algebra system Maxima
      wxmaxima
      # nixpkgs: Open source, cross platform, free C, C++ and Fortran IDE
      codeblocksFull
      # nixpkgs: Portable command-line driven graphing utility for many platforms
      gnuplot
      # nixpkgs: Modern TUI calendar and task manager with minimal and customizable UI
      calcure
      # nixpkgs: Desktop version of draw.io for creating diagrams
      drawio
      #      taskwarrior3
      # nixpkgs: Simple CLI pomodoro timer using desktop notifications written in Rust
      pomodoro
      # nixpkgs: Listen to different sounds
      blanket
      # nixpkgs: GUI dialog tool for shell scripts
      yad
    ];
  };
}
