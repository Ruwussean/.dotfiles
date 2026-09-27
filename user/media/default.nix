{ pkgs, ... }:

{
  imports = [
    ./chat.nix
    ./emulators.nix
  ];

  home.packages = with pkgs; [
    vlc
  ];
}
