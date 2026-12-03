{
  pkgs,
  groups,
  lib,
  ...
}:
{
  config = lib.mkIf groups.desktopers (
    lib.mkMerge [
      {
        home.packages =
          [ ]
          ++ lib.optionals groups.desktopers (
            with pkgs;
            [
              qbittorrent
            ]
          );
      }

      (lib.mkIf groups.flatpakkers {
        # services.flatpak.packages =
        #   [ ]
        #   ++ (lib.optionals groups.flatpakkers [
        #     "de.haeckerfelix.Fragments"
        #   ]);
      })
    ]
  );
}
