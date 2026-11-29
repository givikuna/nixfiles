{
  pkgs,
  lib,
  groups,
  ...
}:
let
  hyprland-enabled = groups.hyprlanders || groups.hyprgruvboxers;
in
{
  imports =
    [ ]
    ++ lib.optionals hyprland-enabled [
      ./modules/swayosd.nix
      ./modules/tuigreet.nix

      ./modules/wayland/wayland.nix
    ];

  config = lib.mkIf hyprland-enabled {
    programs.hyprland = {
      enable = true;
      withUWSM = true;
      portalPackage = pkgs.xdg-desktop-portal-hyprland;
      xwayland.enable = true;
    };

    environment.systemPackages = with pkgs; [
      # inputs.hyprland-virtual-desktops.packages.${pkgs.stdenv.hostPlatform.system}.virtual-desktops

      grim
      slurp
    ];

    environment.pathsToLink = [ "/share/hypr" ];
  };
}
