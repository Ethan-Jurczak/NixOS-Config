{ pkgs, inputs, config, ...}:
{
   imports = [
   inputs.sops-nix.nixosModules.sops
   ];

   sops.defaultSopsFile = ./secrets/framework/secrets.yaml;
   sops.defaultSopsFormat = "yaml";

   sops.age.keyFile = "/home/ethan/.config/sops/age/keys.txt";
   sops.age.sshKeyPaths =[];

   sops.secrets.example_key = {};
   }

