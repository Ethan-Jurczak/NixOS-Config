{ config, pkgs, ...}:
{
# Bootloader.
	boot.loader.systemd-boot.enable = true;
	boot.loader.efi.canTouchEfiVariables = true;
	boot.kernelParams = [
	"pcie_aspm=force"
	"nvme_core.default_ps_max_latence_us=0"
	];
}
