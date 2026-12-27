{
  lib,
  groups,
  username,
  ...
}:
{
  imports = [
    ./modules/folders.nix

    ./modules/shell.nix
    ./modules/cli-tools.nix
    ./modules/scripts.nix

    ./modules/cursor.nix
    ./modules/fonts.nix

    ./modules/dev-tools.nix
    ./modules/security.nix

    ./modules/hardware.nix
  ]
  ++ lib.optionals groups.desktopers [
    ./modules/gamedev.nix
    ./modules/gtk.nix
  ]
  ++ lib.optionals groups.guixers [
    ./modules/guix.nix
  ]
  ++ lib.optionals groups.wyrteners [
    ./modules/wyrten.nix
  ]
  ++ lib.optionals groups.hyprgruvboxers [
    ./modules/desktop/hyprgruvbox/desktop.nix
  ]
  ++ lib.optionals groups.plasmacatters [
    ./modules/desktop/plasmacat/desktop.nix
  ]
  ++ lib.optionals groups."resume-workers" [
    ./packages/configurations/applications/resumeworks/package.nix
  ]
  ++ lib.optionals groups.multiversers [
    ./modules/multiverse.nix
  ]
  ++ lib.optionals groups.neocosmiccers [
    ./modules/desktop/neocosmic/desktop.nix
  ]
  ++ lib.optionals groups.mwauners [
    ./modules/apps/books.nix
  ]
  ++ lib.optionals groups.ryokupkgs-users [
    ./modules/apps/ryoku.nix
  ];

  home.username = username;
  # home.homeDirectory = "/home/${username}";
  home.stateVersion = "26.05";

  programs.home-manager.enable = true;
}
