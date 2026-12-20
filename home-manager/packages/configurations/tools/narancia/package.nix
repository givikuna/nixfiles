{ inputs, pkgs, ... }: {
  home.packages = [
    inputs.narancia.packages.${with pkgs; system}.narancia
  ];
}
