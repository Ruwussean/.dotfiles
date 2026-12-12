{ pkgs, ... }:

{
  home.packages = with pkgs; [
    recomplauncher
    quiver-launcher
  ];
}
