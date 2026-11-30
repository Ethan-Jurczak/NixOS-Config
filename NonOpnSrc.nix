{config, pkgs, ...}:
{
nixpkgs.config.allowUnfreePredicate = pkg:
  builtins.elem (pkgs.lib.getName pkg) [
    "corefonts"
    "vscode"
  ];
 users.users.ethan.packages = with pkgs; [
    python3Packages.mypy
  ];

programs.vscode = {
  enable = true;
  extensions = with pkgs.vscode-extensions; [
    ms-python.python
    matangover.mypy
    ms-python.pylint
  ];
};
}

