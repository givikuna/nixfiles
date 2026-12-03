{
  # pkgs,
  lib,
  groups,
  ...
}:
{
  imports =
    [ ]
    ++ lib.optionals groups.desktopers [
      ../../packages/configurations/applications/dolphin/package.nix
      ../../packages/configurations/applications/luciole/package.nix
    ];

  home.packages =
    [ ]
    ++ lib.optionals groups.desktopers [
      # thunar
    ];
}
