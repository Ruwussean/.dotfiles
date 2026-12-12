{ pkgs, ... }:

{
  imports = [
    ./duckstation.nix
  ];

  home.packages = [

    pkgs.pcsx2
    pkgs.rpcs3
    pkgs.melonds
    pkgs.dolphin-emu
  ];

} 
