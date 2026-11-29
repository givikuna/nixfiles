{ lib, groups, ... }:
let
  wayland-enabled = groups.waylanders || groups.hyprgruvboxers || groups.hyprlanders;
in
{
  imports =
    [ ]
    ++ lib.optionals wayland-enabled [
      ./modules/wayland-session-vars.nix
    ];
}
