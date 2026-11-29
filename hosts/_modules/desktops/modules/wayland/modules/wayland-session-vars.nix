{ lib, groups, ... }:
lib.mkIf groups.waylanders {
  environment.sessionVariables = {
    NIXOS_OZONE_WL = "1";
  };
}
