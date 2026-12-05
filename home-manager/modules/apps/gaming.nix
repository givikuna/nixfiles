{
  pkgs,
  lib,
  groups,
  ...
}:
{
  imports =
    [ ]
    ++ lib.optionals (groups.nix-gamers || groups.desktopers) [
      # ./modules/sls-steam.nix

      ../../packages/configurations/applications/prismlauncher/package.nix
    ];

  config = lib.mkIf groups.desktopers (
    lib.mkMerge [
      {
        home.packages =
          [ ]
          ++ lib.optionals groups.nix-gamers (
            with pkgs;
            [
              protonup-qt
              mangohud
              # itch
              lutris
              heroic
            ]
          );
      }

      (lib.mkIf groups.flatpakkers {
        services.flatpak.packages =
          [ ]
          ++ lib.optionals (groups.nix-gamers || groups.flatpakkers) [
            # "ro.go.hmlendea.SokoGrump"
            # "com.endlessnetwork.aqueducts"
            # "sh.ppy.osu"
            "com.mojang.Minecraft"
            "org.vinegarhq.Sober"
          ];
      })
    ]
  );
}
