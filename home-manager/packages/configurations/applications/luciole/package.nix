{
  inputs,
  lib,
  groups,
  ...
}:
{
  imports = [
    inputs.luciole.homeModules.default
  ]
  ++ lib.optionals groups.hyprgruvboxers [
    ./themes/gruvbox.nix
  ];

  programs.luciole = {
    enable = true;

    settings = {
      browser = {
        view_mode = "grid";

        density = "comfortable";
        show_type_caption = true;
        compact_menus = true;

        filename_truncation = "middle";

        color_scheme = "dark";
        show_hidden = false;
        show_emblems = true;
        show_backups = true;
        always_show_status_bar = true;
      };
    };
  };

  # services.gvfs.enable = true;
  # services.avahi.enable = true;
}
