{
  inputs,
  pkgs,
  groups,
  lib,
  ...
}:
lib.mkIf groups.desktopers {
  xdg.portal = {
    extraPortals = [
      inputs.luciole.packages.${pkgs.stdenv.hostPlatform.system}.default
      pkgs.xdg-desktop-portal-gtk
    ];

    config.common = {
      "org.freedesktop.impl.portal.FileChooser" = [
        "luciole"
        "gtk"
      ];
    };
  };
}
