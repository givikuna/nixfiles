{ ygrps, groups, ... }: {
  imports =
    [ ]
    ++ ygrps.optionals groups.aigesters [
      ../../packages/configurations/tools/aigest/package.nix
    ];
}
