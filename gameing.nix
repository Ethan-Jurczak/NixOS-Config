{config, pkgs, ...}:
{
 environment.systemPackages = [
    pkgs.steam
    pkgs.waydroid
    pkgs.wl-clipboard
  ];
  programs.steam = {
  enable = true;
  remotePlay.openFirewall = true;
  dedicatedServer.openFirewall = true;
  localNetworkGameTransfers.openFirewall = true;
};
  virtualisation.waydroid.enable = true;
  # Newer kernel versions may need
  virtualisation.waydroid.package = pkgs.waydroid-nftables;
programs.gamemode.enable = true;
  }
