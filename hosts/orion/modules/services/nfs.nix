{ username, ... }:
{
  systemd.tmpfiles.rules = [
    "d /home/${username}/Storage 0755 ${username} users -"
  ];

  services.nfs.server = {
    enable = true;
    exports = ''
      /home/${username}/Storage 192.168.0.0/24(rw,sync,no_subtree_check,all_squash,anonuid=1000,anongid=100)
    '';
  };

  networking.firewall.allowedTCPPorts = [ 2049 ];
}
