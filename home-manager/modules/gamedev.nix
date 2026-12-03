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
      # ./devtools/android-dev.nix

      ../packages/derivations/applications/fyrox-project-manager/package.nix
    ];

  home.packages =
    [ ]
    ++ lib.optionals groups.desktopers (
      with pkgs;
      [
        godot
      ]
    );
}
