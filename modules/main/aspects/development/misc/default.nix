{
  flake.nixosModules.misc = { pkgs, ... }:{
  environment.systemPackages = with pkgs; [
    # --- API Clients ---
    # nixpkgs: Simple API client (postman like) in your terminal
    atac # Feature-full API client TUI in Rust

    # --- JSON Tools ---
    # nixpkgs: Terminal JSON viewer
    fx # Terminal JSON viewer & processor
  ];
};
}
