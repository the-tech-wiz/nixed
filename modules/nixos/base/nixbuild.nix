{
  flake.modules.nixos.base = {
    programs.ssh.extraConfig = ''
      Host eu.nixbuild.net
        PubkeyAcceptedKeyTypes ssh-ed25519
        ServerAliveInterval 60
        IdentityFile /etc/ssh/ssh_host_ed25519_key
    '';
    # to access nixbuild settings: sudo ssh -i <the key above, e.g. /etc/ssh/ssh_host_ed25519_key> eu.nixbuild.net

    programs.ssh.knownHosts = {
      nixbuild = {
        hostNames = ["eu.nixbuild.net"];
        publicKey = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIPIQCZc54poJ8vqawd8TraNryQeJnvH1eLpIDgbiqymM";
      };
    };

    nix = {
      distributedBuilds = true;
      settings.builders-use-substitutes = true;
      buildMachines = [
        {
          hostName = "eu.nixbuild.net";
          system = "x86_64-linux";
          maxJobs = 100;
          speedFactor = 10;
          supportedFeatures = ["benchmark" "big-parallel" "kvm" "nixos-test" "ca-derivations"];
        }
      ];
    };
  };
}
