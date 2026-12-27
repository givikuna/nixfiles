{
  pkgs,
  ygrps,
  groups,
  lib,
  ...
}:
ygrps.mk-if groups.ryokupkgs-users {
  imports = [
    ../../packages/configurations/applications/ryotunes/package.nix
    ../../packages/configurations/applications/ryomanager/package.nix
    ../../packages/configurations/applications/ryoport/package.nix
    ../../packages/configurations/applications/ryofiles/package.nix
  ];

  home.packages = with pkgs; [
    material-symbols
    inter
    fraunces
    rubik
    readexpro
    (google-fonts.override { fonts = [ "Space Grotesk" ]; })
    nerd-fonts.jetbrains-mono
  ];

  xdg.cacheFile."ryoku/colors.json" = lib.mkIf groups.hyprgruvboxers {
    source = ../../../dotfiles/ryoku/hyprgruvbox/colors.json;
  };
}
