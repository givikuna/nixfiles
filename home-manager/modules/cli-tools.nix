{
  pkgs,
  ...
}:
{
  imports = [
    ./nutils/nutils.nix

    ../packages/configurations/tools/emacs/package.nix
    ../packages/configurations/tools/narancia/package.nix
  ];

  home.packages = with pkgs; [
    curl

    zenith
    bandwhich

    tokei

    yt-dlp

    cava

    sioyek

    caligula

    speedtest-cli

    # git
    git-graph
    repomix

    # guixPackages.hello
  ];
}
