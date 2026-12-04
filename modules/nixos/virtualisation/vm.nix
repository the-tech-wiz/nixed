{
  flake.modules.nixos.virtualization = {pkgs, ...}: {
    environment.systemPackages = with pkgs; [
      quickemu
      distrobox
      minikube
    ];
    virtualisation.spiceUSBRedirection.enable = true;
    virtualisation.virtualbox.host.enable = true;
    users.extraGroups.vboxusers.members = ["techwiz" "root"];
  };
}
