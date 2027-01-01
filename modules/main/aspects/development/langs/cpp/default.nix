{ ... }: {
  flake.nixosModules.lang-cpp = { pkgs, config, ... }: {
    home-manager.users.${config.preferences.user.name} = {
      home.packages = with pkgs; [
        # --- C / C++ / Build Systems ---
        # nixpkgs: Standalone command line tools for C++ development
        clang-tools # Includes clang-format
        # nixpkgs: GNU Compiler Collection, version 16.2.0 (wrapper script)
        gcc # GNU compiler collection
        # nixpkgs: Tool to control the generation of non-source files from sources
        gnumake # Make files
        # nixpkgs: Cross-platform, open-source build system generator
        cmake # Cross-platform build system
        # nixpkgs: Tool that allows packages to find out information about other packages (wrapper script)
        pkg-config # Package information finder
        # nixpkgs: CMake LSP Implementation
        cmake-language-server
        # nixpkgs: GNU Project debugger
        gdb
        # nixpkgs: Debugging and profiling tool suite
        valgrind
      ];
    };
  };
}
