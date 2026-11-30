{ self, inputs, ... }: {
  flake.nixosModules.ml =
    { ... }:
    {
      imports = [
  #      self.nixosModules.hermes # just ew for now
        self.nixosModules.opencode
        self.nixosModules.copilot
      ];
   };
}
