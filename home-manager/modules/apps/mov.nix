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
      # ../../packages/configurations/applications/gonwatch/package.nix
    ];

  config = lib.mkIf groups.desktopers {
    home.packages = [
      # ani-cli
    ];
  };
}
