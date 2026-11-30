{
description = "Ethan's Framework 13 NixOS config";

inputs = {
	nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";

	nix-hardware.url = "github:NixOS/nixos-hardware/master";

	sops-nix.url = "github:Mic92/sops-nix";

	home-manager = {
	url = "github:nix-community/home-manager/release-26.05";
	inputs.nixpkgs.follows = "nixpkgs";
	};
	};
outputs = { self, nixpkgs, nixos-hardware, home-manager, ...}@inputs: {
	nixosConfigurations.framework = nixpkgs.lib.nixosSystem {
		system = "x86_64-linux";
		specialArgs = {inherit inputs; };
		modules = [
		./hosts/framework
		nixos-hardware.nixosModules.framework-intel-core-ultra-series1

		home-manager.nixosModules.home-manager
		{
			home-manager.useGlobalPkgs = true;
			home-manager.useUserPackages = true;
			home-manager.users.ethan = import ./home.nix;
		}
			];
								};

      nixosConfigurations.tower = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      specialArgs = { inherit inputs; };
      modules = [ ./hosts/tower ];
    };
								};
}

