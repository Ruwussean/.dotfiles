{ config, pkgs, ... }:

{
  # Enable the Tailscale daemon and CLI
  services.tailscale.enable = true;

  # Optional: Allow Tailscale traffic and UDP port through the firewall
  networking.firewall = {
    trustedInterfaces = [ "tailscale0" ];
    allowedUDPPorts = [ config.services.tailscale.port ];
  };

  environment.systemPackages = with pkgs; [
    moonlight-qt
  ];

}
