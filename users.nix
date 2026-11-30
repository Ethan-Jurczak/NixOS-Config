{ config, pkgs, ...}:

{
 users.users.ethan = {
    isNormalUser = true;
    description = "Ethan";
    extraGroups = [ "networkmanager" "wheel" ];
    packages = with pkgs; [
      kdePackages.kate
    #  thunderbird
    ];
};
environment.variables = {
    EDITOR = "nvim";
    VISUAL = "nvim";
  };
}
