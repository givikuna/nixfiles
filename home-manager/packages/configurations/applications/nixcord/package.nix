{
  inputs,
  ...
}:
{
  imports = [ inputs.nixcord.homeModules.nixcord ];

  config = {

    programs.nixcord = {
      enable = true;

      # quickCss = "/* */";
      #
      # config = {
      #   useQuickCss = true;
      #
      #   themeLinks = [
      #     "https://codeberg.org/giviko/gv-themes/raw/branch/main/nixcord/gruvbox-dark.theme.css"
      #   ];
      #
      #   frameless = true;
      #
      #   plugins = {
      #     alwaysAnimate.enable = true;
      #   };
      # };
    };

    xdg.desktopEntries.discord = {
      name = "Nixcord";
      genericName = "Internet Messenger";
      exec = "discord";
      icon = "discord";
      type = "Application";
      categories = [
        "Network"
        "InstantMessaging"
      ];
      terminal = false;
    };
  };
}
