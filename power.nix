{ config, pkgs, ... }:
{
#powermanagement
  powerManagement.powertop.enable = true;
  services.thermald.enable = true;
  powerManagement.enable = true;
}
