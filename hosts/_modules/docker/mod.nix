{
  username,
  groups,
  lib,
  ...
}:
let
  docker-enabled = groups.dockerers;
in
{
  config = lib.mkIf docker-enabled {
    virtualisation.docker = {
      enable = true;
    };

    users.users.${username}.extraGroups = [ "docker" ];
  };
}
