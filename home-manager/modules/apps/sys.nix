{
  pkgs,
  lib,
  groups,
  ...
}:
{
  config = lib.mkIf groups.desktopers {
    home.packages =
      [ ]
      ++ lib.optionals groups.desktopers (
        with pkgs;
        [
          # easyeffects
          nwg-displays
          pwvucontrol
          pavucontrol
        ]
      );
  };
}
