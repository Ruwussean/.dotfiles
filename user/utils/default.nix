{ pkgs, ... }:

{
  imports = [ 
    ./btop
    ./vscode.nix
    ./streaming.nix
    ./virtual-machine.nix
  ];

  programs.git.enable = true;

  programs.fish.enable = true;

  home.packages = [
    pkgs.nano	
  ];

}
