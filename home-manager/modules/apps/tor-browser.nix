{
  lib,
  groups,
  pkgs,
  ...
}:
{
  config = lib.mkIf groups.desktopers {
    home.packages =
      [ ]
      ++ ((with lib; optionals) (with groups; torrers) (
        with pkgs;
        [
          tor-browser
        ]
      ));
  };
}
