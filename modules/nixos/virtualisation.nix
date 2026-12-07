{
  flake.modules.nixos.virtualisation = {pkgs, ...}: {
    virtualisation = {
      # == containers ==
      containers.enable = true;
      podman = {
        enable = true;
        #
        # Create a `docker` alias for podman, to use it as a drop-in replacement
        dockerCompat = true;

        # Required for containers under podman-compose to be able to talk to each other.
        defaultNetwork.settings.dns_enabled = true;
      };

      # == VMs ==
      spiceUSBRedirection.enable = true;
      virtualbox.host.enable = true;
    };

    environment.systemPackages = with pkgs; [
      # == containers ==
      dive # look into docker image layers
      podman-tui # status of containers in the terminal
      # docker-compose # start group of containers for dev
      podman-compose # start group of containers for dev
      minikube
      vagrant

      # == VMs ==
      quickemu
      distrobox
      virtualbox
    ];
    users.extraGroups.vboxusers.members = ["techwiz" "root"];
  };
}
