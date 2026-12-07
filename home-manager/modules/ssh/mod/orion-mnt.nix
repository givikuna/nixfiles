{
  groups,
  ygrps,
  username,
  ...
}:
ygrps.mk-if (groups.sshers && groups.orion-mnters) {
  programs.ssh = {
    matchBlocks = {
      "*" = {
        addKeysToAgent = "yes";
      };
      "orion" = {
        hostname = "orion.local";
        user = username;
      };
    };
  };
}
