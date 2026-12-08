{
  username,
  ygrps,
  groups,
  ...
}:
ygrps.mk-if groups.orion-mnters {
  imports = [
    ./modules/avahi.nix
  ];

  fileSystems."/mnt/orion-storage" = {
    device = "orion.local:/home/${username}/Storage";
    fsType = "nfs";
    options = [
      "nfsvers=4.2"
      "x-systemd.automount"
      "noauto"
      "x-systemd.idle-timeout=600"
      "x-systemd.mount-timeout=5s"
      "_netdev"
      "soft"
      "timeo=30"
      "x-gvfs-show"
      "x-gvfs-name=Orion"
    ];
  };

  systemd.tmpfiles.rules = [
    "L+ /home/${username}/Orion - - - - /mnt/orion-storage"
  ];
}
