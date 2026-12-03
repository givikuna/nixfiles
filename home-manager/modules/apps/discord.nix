{ lib, groups, ... }: {
  imports =
    [ ]
    ++ lib.optionals groups.desktopers [
      ../../packages/configurations/applications/nixcord/package.nix

      # ../../packages/configurations/applications/discord/package.nix
    ];
}
