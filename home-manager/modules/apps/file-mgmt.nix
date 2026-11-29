{
  # pkgs,
  ...
}:
{
  imports = [
    ../../packages/configurations/applications/dolphin/package.nix
    ../../packages/configurations/applications/luciole/package.nix
  ];

  home.packages = [
    # thunar
  ];
}
