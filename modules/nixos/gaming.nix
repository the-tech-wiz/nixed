{
  flake.modules.nixos.gaming = {pkgs, ...}: {
    # steam
    programs.gamemode.enable = true;
    programs.steam = {
      enable = true;
      extraCompatPackages = with pkgs; [
        proton-ge-bin
      ];
    };
    environment.systemPackages = with pkgs; [
      # heroic
      heroic

      # brc modding
      r2modman
      # terraria & sts2 modding
      dotnet-sdk_8
      # minecraft modding
      prismlauncher
    ];
    environment.sessionVariables = {DOTNET_ROOT = "${pkgs.dotnet-sdk_8}/share/dotnet/";};
  };
}
