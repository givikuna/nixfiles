{
  username,
  groups,
  lib,
  ...
}:
{
  imports = [
    ./_modules/system/bluetooth.nix
    ./_modules/system/keyring.nix
    ./_modules/system/pipewire.nix
    ./_modules/system/printing.nix
    # ./_modules/system/sys-cleanup.nix
    ./_modules/system/shell-dec.nix
    ./_modules/system/boot.nix

    ./_modules/gc/mod.nix

    ./_modules/packaging/distrobox.nix
    ./_modules/packaging/unfree.nix

    ./_modules/sec/audit.nix
    ./_modules/sec/firewall.nix

    ./_modules/certs/common.nix

    ./_modules/overlays/nur.nix

    ./_modules/misc/fonts.nix
    ./_modules/misc/nix-ld.nix

    ./_modules/nix/default.nix

    ./_modules/secrets/ynternals.nix

    ./_modules/sec/tools/default.nix

    ./_modules/settings/calm-rebuild.nix

    ./_modules/screen-record/default.nix

    # ./_modules/glistix/mod.nix

    # CAREFUL HERE
    ./_hotfix
    ./_modules/_meta/xdg/portal.nix
  ]
  ++ lib.optionals groups.waydroiders [
    ./_modules/virt/waydroid.nix
  ]
  ++ lib.optionals groups.guixers [
    ./_modules/guix/mod.nix
  ]
  ++ lib.optionals groups.flatpakkers [
    ./_modules/packaging/flatpak.nix
  ]
  ++ lib.optionals groups.boxers [
    ./_modules/misc/boxes.nix
  ]
  ++ lib.optionals groups.proton-vpners [
    ./_modules/sec/protonvpn.nix
  ]
  ++ lib.optionals groups.seraphimers [
    ./_modules/seraphim/client.nix
  ]
  ++ lib.optionals groups.wyrteners [
    ./_modules/ai/default.nix
  ]
  ++ lib.optionals groups.rewinders [
    ./_modules/rewindvm/mod.nix
  ]
  ++ lib.optionals groups.evixers [
    ./_modules/evix/mod.nix
  ]
  ++ lib.optionals groups.hyprgruvboxers [
    ./_modules/desktops/hyprland.nix
    ./_modules/session_variables/desktop/hyprgruvbox/vars.nix
  ]
  ++ lib.optionals groups.dockerers [
    ./_modules/docker/mod.nix
  ]
  ++ lib.optionals groups.glistixers [
    ./_modules/glistix/mod.nix
  ]
  ++ lib.optionals groups.plasmacatters [
    ./_modules/desktops/plasma.nix
  ]
  ++ lib.optionals groups.ryokuers [
    ./_modules/desktops/ryoku.nix
  ]
  ++ lib.optionals groups.torrers [
    ./_modules/sec/tor.nix
  ]
  ++ lib.optionals groups.neocosmiccers [
    ./_modules/desktops/cosmic.nix
  ]
  ++ lib.optionals groups.factorsealers [
    ./_modules/factorseal/default.nix
  ]
  ++ lib.optionals groups.ietsers [
    ./_modules/iets/mod.nix
  ];

  # nix allowances
  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  # networking
  networking.networkmanager.enable = true;

  # users & groups
  security.polkit.enable = true;
  users.users."${username}" = {
    isNormalUser = true;
    extraGroups = [
      "networkmanager"
      "wheel"
      "video"
      "input"
    ];
  };

  security.rtkit.enable = true;

  # force chromium based apps to use wayland
  environment.sessionVariables = {
    XDG_DATA_DIRS = [
      "/run/current-system/sw/share"
      "/home/${username}/.nix-profile/share"
    ];
  };

  # for proper usb reading
  services.udisks2.enable = true;
  services.gvfs.enable = true;

  programs.dconf.enable = true;

  #

  time.timeZone = "America/New_York";

  i18n.defaultLocale = "en_US.UTF-8";

  console.keyMap = "us";

  system.stateVersion = "23.11";
}
