{
  flake.nixosModules.sops = { pkgs, config, lib, inputs, ...}: {
        imports = [
          inputs.sops-nix.nixosModules.sops
        ];

        sops = {
          defaultSopsFile = ../../../../../secrets/secrets.yaml;
          defaultSopsFormat = "yaml";
          age.sshKeyPaths = [ config.preferences.sops.sshdKeyPath ];
        };

        environment.systemPackages = with pkgs; [
          # nixpkgs: Simple and flexible tool for managing secrets
          sops

          # --- openssl ---
          # nixpkgs: Cryptographic library that implements the SSL and TLS protocols
          openssl
          # --- Pass & Gnupg ---
          # Required by Proton Bridge
          # nixpkgs: Stores, retrieves, generates, and synchronizes passwords securely
          pass
          # nixpkgs: Modern release of the GNU Privacy Guard, a GPL OpenPGP implementation
          gnupg
          # nixpkgs: Modern encryption tool with small explicit keys
          age
          #      proton-vpn
          # --- Bitwarden ---
          # nixpkgs: Secure and free password manager for all of your devices
          bitwarden-cli
        ];
      };
  }
