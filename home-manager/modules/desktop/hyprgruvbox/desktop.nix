{ lib, groups, ... }:
{
  imports =
    [ ]
    ++ lib.optionals groups.hyprgruvboxers [
      ./packages/packages.nix
      ./configs/configs.nix
    ];
}
