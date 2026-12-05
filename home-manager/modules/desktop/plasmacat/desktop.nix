{ lib, groups, ... }: {
  imports =
    [ ]
    ++ lib.optionals groups.plasmacatters [
      ./packages/packages.nix
    ];
}
