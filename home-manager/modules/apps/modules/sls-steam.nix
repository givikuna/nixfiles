{
  # inputs,
  # groups,
  # lib,
  ...
}:
{
  #imports =
  #  [ ]
  #  ++ lib.optionals groups.nix-gamers (
  #    with inputs;
  #    with sls-steam;
  #    with homeModules;
  #    [
  #      sls-steam
  #    ]
  #  );
  #
  #config = lib.mkIf groups.nix-gamers {
  #  services.sls-steam = {
  #    config = {
  #      PlayNotOwnedGames = true;
  #      DisableFamilyShareLock = true;
  #
  #      Notifications = true;
  #      API = false;
  #
  #      WarnHashMissmatch = true;
  #
  #      AdditionalApps = [
  #        620
  #        400
  #        753640
  #      ];
  #
  #      DlcData = {
  #        #
  #      };
  #    };
  #  };
  #};
}
