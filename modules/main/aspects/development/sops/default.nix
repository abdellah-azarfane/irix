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
          sops # Simple and flexible tool for managing secrets

          # --- openssl ---
          openssl # Cryptographic library that implements the SSL and TLS protocols
          # --- Pass & Gnupg ---
          # Required by Proton Bridge
          pass # Stores, retrieves, generates, and synchronizes passwords securely
          gnupg # Modern release of the GNU Privacy Guard, a GPL OpenPGP implementation
          age # Modern encryption tool with small explicit keys
          #      proton-vpn
          # --- Bitwarden ---
          bitwarden-cli # Secure and free password manager for all of your devices
        ];
      };
  }
