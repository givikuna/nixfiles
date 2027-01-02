{ ... }: {
  programs.xiu = {
    enable = true;

    enableBashIntegration = true;
    enableZshIntegration = true;
    enableFishIntegration = true;
    enableNushellIntegration = true;
    enableElvishIntegration = true;

    config = {
      default-editor = "vscode";
    };

    projects = {
      #
    };
  };
}
