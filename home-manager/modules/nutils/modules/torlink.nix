{
  ygrps,
  groups,
  lib,
  ...
}:
ygrps.mk-if groups.torlinkers {
  imports =
    [ ]
    ++ (lib.optionals groups.torlinkers [
      ../../../packages/configurations/tools/torlink/package.nix
    ]);
}
