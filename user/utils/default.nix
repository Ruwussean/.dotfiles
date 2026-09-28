{ pkgs, ... }:

{
  imports = [ 
    ./btop
    ./vscode.nix
    ./streaming.nix
    ./programs.nix
  ];

  programs.git.enable = true;

  programs.fish.enable = true;

  home.packages = [
    pkgs.nano	
  ];

}
