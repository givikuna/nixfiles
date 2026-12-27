{ ygrps, groups, ... }:
ygrps.mk-if groups.ryokupkgs-users {
  xdg.configFile."ryotunes/skins/hyprgruvbox/skin.json".source =
    ../../../../../../dotfiles/ryoku/hyprgruvbox/skin.json;
}
