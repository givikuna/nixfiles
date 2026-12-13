{ ygrps, groups, ... }: {
  imports =
    [ ]
    ++ ygrps.optionals groups.mwauners [
      ../../packages/configurations/applications/mwaune/package.nix
    ];
}
