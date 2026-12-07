{ lib, config, ... }:
lib.mkIf (config.networking.hostName == "orion") {
  networking.firewall = {
    enable = true;
    logRefusedConnections = true;
  };
}
