{ ygrps, groups, ... }:
ygrps.mk-if groups.multiversers {
  imports = [
    ./mod/ollama.nix
    ./mod/protonvpn.nix
  ];

  multiverse = {
    enable = true;

    config = {
      allowUnfree = true;
    };
  };
}
