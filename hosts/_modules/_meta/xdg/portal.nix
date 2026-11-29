{
  pkgs,
  lib,
  groups,
  ...
}:
{
  imports =
    [ ]
    ++ lib.optionals groups.desktopers [
      ./mod/apps/luciole.nix
    ];

  xdg.portal = {
    enable = true;
    xdgOpenUsePortal = true;

    extraPortals =
      [ ]
      ++ lib.optionals groups.desktopers (
        with pkgs;
        [
          xdg-desktop-portal-gtk
        ]
      )
      ++ lib.optionals (groups.hyprlanders || groups.hyprgruvboxers) (
        with pkgs;
        [
          xdg-desktop-portal-hyprland
        ]
      );
  };
}
