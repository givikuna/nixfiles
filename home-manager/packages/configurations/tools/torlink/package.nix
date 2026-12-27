{
  inputs,
  pkgs,
  ygrps,
  groups,
  ...
}:
ygrps.mk-if groups.torlinkers {
  home.packages = with pkgs; [
    inputs.torlink.packages.${with pkgs; system}.default
  ];
}
