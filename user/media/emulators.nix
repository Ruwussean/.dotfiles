{ nixpkgs, pkgs, config, ... }:

{
  home.packages = with pkgs; [
    duckstation
    pcsx2
    rpcs3
    melonds
    dolphin-emu
  ];
}