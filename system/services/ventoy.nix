{ config, pkgs, ... }:

{
  
  environment.systemPackages = [
    pkgs.ventoy-full-qt
  ];
  
}