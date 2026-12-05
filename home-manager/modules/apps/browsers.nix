{
  pkgs,
  lib,
  groups,
  ...
}:
{
  imports =
    lib.optionals groups.desktopers [
      ../../packages/configurations/applications/firefox/package.nix
    ]
    ++ lib.optionals (groups.flatpakkers && groups.desktopers) [
      ./modules/brave.nix
    ];

  home.packages =
    [ ]
    ++ lib.optionals groups.desktopers (
      with pkgs;
      [
        google-chrome
        chromium
        # brave
        librewolf
        # inputs.zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.default
        lynx
      ]
    );
}
