{
  inputs,
  groups,
  lib,
  ...
}:
{
  imports =
    [ ]
    ++ lib.optionals (groups.sls-steamers && groups.steamers) (
      with inputs;
      with sls-steam;
      with homeModules;
      [
        sls-steam
      ]
    );

  config = lib.mkIf (with groups; (sls-steamers && steamers)) {
    services.sls-steam = {
      config = {
        PlayNotOwnedGames = true;
        DisableFamilyShareLock = true;

        Notifications = true;
        API = false;

        WarnHashMissmatch = true;

        AdditionalApps = [
          620
          400
          753640
        ];

        DlcData = {
          #
        };
      };
    };
  };
}
