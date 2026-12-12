{ pkgs, ... }:

{
  imports = [
    ./chat.nix
    ./games
  ];

  home.packages = with pkgs; [
    vlc
  ];
}
