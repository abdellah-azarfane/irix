{ self, inputs, ... }: {
  flake.nixosModules.ml =
    { ... }:
    {
      imports = [
        self.nixosModules.copilot
        self.nixosModules.t3
      ];
    };
}
