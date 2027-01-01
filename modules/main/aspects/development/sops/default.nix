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
          sops

          # --- openssl ---
          openssl
          # --- Pass & Gnupg ---
          # Required by Proton Bridge
          pass
          gnupg
          age
          #      proton-vpn
          # --- Bitwarden ---
          bitwarden-cli
        ];
      };
  }
