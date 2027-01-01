{
  flake.nixosModules.misc = { pkgs, ... }:{
  environment.systemPackages = with pkgs; [
    # --- API Clients ---
    atac # Simple API client (postman like) in your terminal

    # --- JSON Tools ---
    fx # Terminal JSON viewer
  ];
};
}
