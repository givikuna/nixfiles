{
  pkgs,
  ygrps,
  groups,
  config,
  ...
}:
ygrps.mk-if groups.proton-vpners {
  imports = [
    ../_meta/multiverse/default.nix
  ];

  networking.firewall.checkReversePath = false;

  environment.systemPackages =
    with pkgs;
    [
      wireguard-tools
    ]
    ++ [
      config.multiverse.pinned.proton-vpn
    ];
}
