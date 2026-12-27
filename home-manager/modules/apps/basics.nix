{
  pkgs,
  lib,
  groups,
  ...
}:
{
  home.packages =
    [ ]
    ++ lib.optionals groups.desktopers (
      with pkgs;
      [
        pdfarranger
        evince
        gnome-disk-utility
        # mission-center

        haruna
        mpv
        imv
        ffmpeg
        libreoffice-stable
      ]
    );
}
