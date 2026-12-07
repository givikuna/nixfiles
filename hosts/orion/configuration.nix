{
  nixtants,
  username,
  ...
}:
{
  imports = [
    ../server-common.nix
    ./hardware-configuration.nix

    ./modules/system.nix
    ./modules/services.nix
  ];

  networking.hostName = nixtants.hosts.orion.name;

  users.users.${username} = {
    uid = 1000;
    isNormalUser = true;
    extraGroups = [
      "networkmanager"
      "wheel"
    ];
    openssh.authorizedKeys.keys = [
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIPB6x5Z1z+5xoagU3/OlozpQ99a53RPIwGpR6VzpM9DS givik@minotaur"
    ];
  };

  services.openssh = {
    enable = true;
    openFirewall = true;
    settings = {
      PasswordAuthentication = false;
      PermitRootLogin = "no";
    };
  };

  services.avahi = {
    enable = true;
    nssmdns4 = true;
    openFirewall = true;
    publish = {
      enable = true;
      addresses = true;
    };
  };

  systemd.targets = {
    sleep.enable = false;
    suspend.enable = false;
    hibernate.enable = false;
    hybrid-sleep.enable = false;
  };

  powerManagement.cpuFreqGovernor = "ondemand";
  services.power-profiles-daemon.enable = true;
}
