{
  username,
  groups,
  lib,
  ...
}:
{
  imports = [
    ../common.nix
    ./hardware-configuration.nix

    ./modules/desktop.nix
    ./modules/misc.nix
    ./modules/system.nix

    ../_modules/sec/firejail.nix

    ../_modules/licenses/android_sdk.nix
  ]
  ++ lib.optionals groups.orion-mnters [
    ./modules/orion-mnt.nix
  ];

  networking.hostName = "minotaur";

  hardware.graphics.enable32Bit = true;

  fileSystems."/home/${username}/Storage" = {
    device = "/dev/disk/by-uuid/d3ac3f2e-209b-4269-9d07-7b544c2acb1f";
    fsType = "btrfs";
    options = [
      "nofail"
      "x-systemd.device-timeout=5s"
    ];
  };

  # fileSystems."/mnt/orion-storage" = {
  #   device = "10.100.0.2:/home/givik/Storage";
  #   fsType = "nfs";
  #   options = [
  #     "x-systemd.automount"
  #     "noauto"
  #     "x-systemd.idle-timeout=600"
  #   ];
  # q};

  # forces high-performance energy state
  powerManagement.cpuFreqGovernor = "performance";

  # nvidia driver stuff
  services.xserver.videoDrivers = [ "nvidia" ];

  hardware.nvidia = {
    modesetting.enable = true;
    powerManagement.enable = false;
    powerManagement.finegrained = false;

    open = false;
    nvidiaSettings = true;
    # package = config.boot.kernelPackages.nvidiaPackages.stable;

    prime = {
      /*
        offload = {
          enable = true;
          enableOffloadCmd = true;
        };
      */

      sync.enable = true;

      # run `lspci | grep -E "VGA|3D"`
      # this is to verify the addresses
      intelBusId = "PCI:00:02:0";
      nvidiaBusId = "PCI:01:00:0";
    };
  };

  services.tlp.enable = false; # bad for battery life
  # avoids insufficient power being given

  # custom.ai.enable = true;

  # gamemoderun mangohud %command%
  # in steam
  # put this in steam game properties for launch options
  # also launch applications like davinci with nvidia-offload
}
