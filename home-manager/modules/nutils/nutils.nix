{
  pkgs,
  inputs,
  lib,
  groups,
  ...
}:
{
  imports = [
    ../../packages/configurations/tools/zoxide/package.nix # cd
    ../../packages/configurations/tools/bat/package.nix # cat
    ../../packages/configurations/tools/broot/package.nix # tree
    ../../packages/configurations/tools/anubis-fetch/package.nix # curl

    # fuck
    ../../packages/configurations/shell/pay-respects/package.nix

    # zptr
    ../../packages/configurations/tools/zptr/package.nix

    # cconvert
    ../../packages/configurations/tools/cconvert/package.nix

    ./modules/comma.nix
    ./modules/top.nix
    ./modules/git.nix
    ./modules/json.nix
    ./modules/log.nix
    ./modules/html.nix
    ./modules/fetch.nix
  ]
  ++ lib.optionals groups.torlinkers [
    ./modules/torlink.nix
  ];

  home.packages = with pkgs; [
    inputs.rip.packages.${pkgs.stdenv.hostPlatform.system}.default # rm

    ripgrep # grep # rg
    ripsecrets

    fd # find
    fclones
    fzf

    eza # ls

    sd # sed
    xh # curl/httpie
    dust # du
    delta # diff
    procs # ps
    hyperfine # time
    ouch # zip
    bandwhich
    # qsv

    grex
    choose
    pipr

    gping # ping

    pueue
    watchexec

    dua
    dysk

    tldr

    lemmeknow

    # this thing causes the whole system to crash somehow??
    # not worth it
    # tealdeer

    hexyl
  ];
}
