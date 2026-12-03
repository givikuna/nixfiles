{ lib, groups, ... }:
{
  imports =
    [ ]
    ++ lib.optionals groups.neocosmiccers [
      ./configs/configs.nix
      ./settings/settings.nix
    ];
}
