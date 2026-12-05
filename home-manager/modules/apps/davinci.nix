{
  inputs,
  lib,
  groups,
  ...
}:
{
  home.packages =
    [ ]
    ++
      lib.optionals
        (
          let
            is-desktop = groups.desktopers;
            uses-davinci = groups.davinciers;
          in
          (is-desktop && uses-davinci)
        )
        [
          inputs.davinci.packages.x86_64-linux.default
        ];
}
