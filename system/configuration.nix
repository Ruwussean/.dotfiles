#/etc/nixos/configuration.nix

{ config, lib, pkgs, ... }:

{
  imports = [
    ./hardware-configuration.nix
    ./services
  ];
  
  services.flatpak.enable = true;

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  nixpkgs.config.allowUnfree = true;

  system.stateVersion = "26.05";

  services.udev.extraRules = ''
    SUBSYSTEM=="usb", ATTR{idVendor}=="1234", MODE="0666"
    '';

  nixpkgs.config.permittedInsecurePackages = [
    "ventoy-qt5-1.1.18"
  ];
  documentation = {
    enable = true;
    doc.enable = false;
  };
  
}
