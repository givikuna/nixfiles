{ ygrps, groups, ... }:
ygrps.mk-if groups.proton-vpners {
  multiverse.pins = {
    proton-vpn = "4.20.0";
  };
}
