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
      ++
        lib.optionals
          (
            let
              is-desktop = groups.desktopers;
            in
            is-desktop
          )
          (
            with pkgs;
            [
              spotify
              spotify-player
            ]
          );
  };
}
