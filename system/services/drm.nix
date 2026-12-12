{ nixpkgs, pkgs, config, ... }:

{
  nixpkgs.config.allowUnfree = true;
  services.flatpak.enable = true;
  
  programs.steam = {
    enable = true;
    remotePlay.openFirewall = true;
    dedicatedServer.openFirewall = true;
  };
  programs.steam.gamescopeSession.enable = true;

  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };

}
