{ ... }: {
  xdg.configFile."luciole/colors.toml".source =
    let
      da-path = ../../../../../../dotfiles/luciole/colors.toml;
    in
    da-path;
}
