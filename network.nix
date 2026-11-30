{ config, pkgs, ...}:
{
 networking.hostName = "framework"; # Define your hostname.
  # networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.

  # Configure network proxy if necessary
  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";
  # Enable Talescale
    services.tailscale.enable = true;
networking.firewall.trustedInterfaces = [ "tailscale0" ];
environment.etc."vbox/networks.conf".text = ''
  * 0.0.0.0/0 ::/0
'';

  # Enable networking
  networking.networkmanager.enable = true;
  # Printing
  services.printing.enable = true;
  services.avahi = {
  	enable = true;
	nssmdns4 = true;
	openFirewall = true; 
	};
}
