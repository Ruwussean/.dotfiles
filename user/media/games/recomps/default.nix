{ inputs, system, ... };

{ 
  imports = [
    ./quiver.nix
  ];

  home.packages = [
    inputs.recomplauncher.packages.${system}.default
  ];

}