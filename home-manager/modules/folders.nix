{
  config,
  ...
}:
{
  xdg.userDirs = {
    enable = true;
    createDirectories = true;

    documents = "${config.home.homeDirectory}/Documents";
    pictures = "${config.home.homeDirectory}/Pictures";
    videos = "${config.home.homeDirectory}/Videos";
    download = "${config.home.homeDirectory}/Download";

    desktop = null;
    music = null;
    publicShare = null;
    templates = null;

    extraConfig = {
      XDG_PROJECTS_DIR = "${config.home.homeDirectory}/Projects";
      XDG_PROJECTS_AMPHISEUM_DIR = "${config.home.homeDirectory}/Projects/Amphiseum";
      XDG_PROJECTS_CROWLEY_DIR = "${config.home.homeDirectory}/Projects/DocCrowley";

      XDG_WORK_DIR = "${config.home.homeDirectory}/Work";
      XDG_EDU_DIR = "${config.home.homeDirectory}/Edu";

      XDG_BOOKS_DIR = "${config.home.homeDirectory}/Books";

      XDG_TESTING_DIR = "${config.home.homeDirectory}/Testing";
      XDG_MACHINES_DIR = "${config.home.homeDirectory}/Machines";
      XDG_BUILDERS_DIR = "${config.home.homeDirectory}/Builders";
      XDG_AI-QUARANTINE_DIR = "${config.home.homeDirectory}/ai-quarantine";
      XDG_CONTRIB = "${config.home.homeDirectory}/Contrib";
    };
  };
}
