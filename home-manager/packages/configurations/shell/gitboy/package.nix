{
  pkgs,
  inputs,
  groups,
  ygrps,
  ...
}:
ygrps.mk-if groups.gitboyers {
  home.packages = [
    inputs.gitboy.packages.${pkgs.system}.default
  ];

  xdg.configFile."gitboy/config.toml".source = ../../../../../dotfiles/gitboy/config.toml;
}
