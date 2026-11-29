{ inputs, ... }: {
  imports = [
    inputs.luciole.homeModules.default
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

        show_hidden = true;
        show_emblems = true;
        show_backups = true;
        always_show_status_bar = true;
      };
    };
  };

  # services.gvfs.enable = true;
  # services.avahi.enable = true;
}
