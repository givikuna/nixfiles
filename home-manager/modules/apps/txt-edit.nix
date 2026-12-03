{
  lib,
  # pkgs,
  groups,
  ...
}:
{
  imports =
    [ ]
    ++ lib.optionals groups.desktopers [
      # ../../packages/configurations/applications/helix/package.nix
      ../../packages/configurations/applications/micro/package.nix
      ../../packages/configurations/applications/neovim/package.nix
      # ../../packages/configurations/applications/zed/package.nix
      ../../packages/configurations/applications/vscode/package.nix
    ]
    ++ lib.optionals (groups.grammers || groups.desktopers) [
      ../../packages/configurations/applications/gram/package.nix
    ];

  home.packages =
    [ ]
    ++ lib.optionals groups.desktopers [
      # qtcreator
    ];
}
