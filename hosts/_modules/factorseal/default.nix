{
  username,
  ygrps,
  groups,
  ...
}:
ygrps.mk-if groups.factorsealers {
  services.factorseal = {
    enable = true;
    mode = "desktop";
    users = [ username ];
  };
}
