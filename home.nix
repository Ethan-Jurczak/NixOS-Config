{config, pkgs, ...}:

{
	imports = [ 


	];

home.username = "ethan";
home.homeDirectory = "/home/ethan";

home.stateVersion = "26.05";

programs.home-manager.enable = true;

programs.git = {
  enable = true;
  settings.user = {
    name = "Ethan Jurczak";
    email = "128324582+Ethan-Jurczak@users.noreply.github.com";
  };
};

home.packages = with pkgs; [
	ripgrep
	fd
	tree
	kicad
	remmina
	burpsuite
	nmap
	pympress
	obs-studio
	vlc
	steam-run
	sops
	];
}
