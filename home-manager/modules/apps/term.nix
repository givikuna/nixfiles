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
      ../../packages/configurations/applications/kitty/package.nix
    ];

  config = lib.mkIf groups.desktopers {
    home.packages =
      [ ]
      ++ lib.optionals groups.desktopers (
        with pkgs;
        [
          tuxedo
        ]
      );
  };
}
