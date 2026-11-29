{
  lib,
  groups,
  ...
}:
let
  evix-enabled = groups.evixers;
in
{
  config = lib.mkIf evix-enabled {
    services.evix = {
      enable = true;

      daemon = {
        enable = true;

        #
      };
    };
  };
}
