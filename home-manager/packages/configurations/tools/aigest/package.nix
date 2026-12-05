{
  pkgs,
  ygrps,
  groups,
  ...
}:
{
  home.packages =
    [ ]
    ++ ygrps.optionals groups.aigesters (
      with pkgs;
      [
        aigest
      ]
    );
}
