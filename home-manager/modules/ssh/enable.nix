{
  ygrps,
  groups,
  lib,
  ...
}:
ygrps.mk-if groups.sshers {
  imports =
    [ ]
    ++ lib.optionals groups.orion-mnters [
      ./mod/orion-mnt.nix
    ];

  programs.ssh = {
    enable = true;
    enableDefaultConfig = false;
  };
}
