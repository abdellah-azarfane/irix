{ ... }: {
  flake.nixosModules.lang-cpp = { pkgs, config, ... }: {
    home-manager.users.${config.preferences.user.name} = {
      home.packages = with pkgs; [
        # --- C / C++ / Build Systems ---
        clang-tools # Standalone command line tools for C++ development
        gcc # GNU Compiler Collection, version 16.2.0 (wrapper script)
        gnumake # Tool to control the generation of non-source files from sources
        cmake # Cross-platform, open-source build system generator
        pkg-config # Tool that allows packages to find out information about other packages (wrapper script)
        cmake-language-server # CMake LSP Implementation
        gdb # GNU Project debugger
        valgrind # Debugging and profiling tool suite
      ];
    };
  };
}
