{

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

    mandara.url = "github:theHamdiz/mandara";
    mandara.inputs.nixpkgs.follows = "nixpkgs";

    dbdelve.url = "github:ShayanAbbas1/dbdelve";

    my-emacs.url = "path:/home/abosafiya/dev/emaxy";
    my-neovim.url = "path:./neovim";

    # darwin.url = "github:nix-darwin/nix-darwin";

    flake-parts.url = "github:hercules-ci/flake-parts";
    nix-cachyos-kernel.url = "github:xddxdd/nix-cachyos-kernel/release";

    import-tree.url = "github:denful/import-tree";
    flake-file.url = "github:denful/flake-file";

    nix-craftapps = {
      url = "github:olafkfreund/nix-craftapps";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    sops-nix.url = "github:Mic92/sops-nix";
    sops-nix.inputs.nixpkgs.follows = "nixpkgs";

    wrapper-modules.url = "github:BirdeeHub/nix-wrapper-modules";
    # hermes-agent.url = "github:NousResearch/hermes-agent";

    helium-flake.url = "github:oxcl/nix-flake-helium-browser";
    helium-flake.inputs.nixpkgs.follows = "nixpkgs";

    zen-browser-flake.url = "github:0xc000022070/zen-browser-flake";
    zen-browser-flake.inputs.nixpkgs.follows = "nixpkgs";
    zen-browser-flake.inputs.home-manager.follows = "home-manager";

    disko.url = "github:nix-community/disko";
    disko.inputs.nixpkgs.follows = "nixpkgs";

    hjem.url = "github:feel-co/hjem";
    hjem.inputs.nixpkgs.follows = "nixpkgs";

    home-manager.url = "github:nix-community/home-manager";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";

    nix-index-database.url = "github:nix-community/nix-index-database";
    nix-index-database.inputs.nixpkgs.follows = "nixpkgs";
  };

  outputs = inputs: inputs.flake-parts.lib.mkFlake { inherit inputs; } (inputs.import-tree ./modules);
}
