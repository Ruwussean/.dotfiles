{ pkgs, ... }:

{
  imports = [
    ./chat.nix
    ./emulators.nix
    ./browsers.nix
  ];

  home.packages = with pkgs; [
    vlc
  ];
}
