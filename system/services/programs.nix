{ pkgs, ... }:

{

  environment.systemPackages = with pkgs; [
    gparted
  ];


  nixpkgs.config.allowUnfreePredicate = pkg:
    builtins.elem (pkg.pname or "") [
      "ventoy"
  ];
  
}
