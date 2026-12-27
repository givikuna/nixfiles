{
  pkgs,
  lib,
  groups,
  ygrps,
  ...
}:
#let
# livescript = import ../packages/derivations/tools/livescript/derivation.nix { inherit pkgs lib; };
#in
{
  imports = [
    # ./devtools/android-dev.nix

    ./devtools/c.nix
    # ./devtools/javascript.nix
    # ./devtools/lua.nix
    # ./devtools/make.nix
    ./devtools/python.nix
    ./devtools/racket.nix
    # ./devtools/jdk.nix
    # ./devtools/perl.nix
    ./devtools/jj.nix

    ./devtools/spell-checker.nix

    ./devtools/qt.nix

    ./devtools/debug.nix
    ./devtools/devenv.nix
    ./devtools/direnv.nix
    ./devtools/nix.nix
    ./devtools/shell.nix
    # ./devtools/nickel.nix
  ]
  ++ lib.optionals groups.imbaers [
    ./devtools/imba.nix
  ]
  ++ lib.optionals groups.gvpkgers [
    # testing
    ./devtools/moonscript.nix
    ./devtools/frege.nix
    ./devtools/ballerina.nix
    ./devtools/livescript.nix
    ./devtools/tl.nix
  ]
  ++ ygrps.optionals groups.aigesters [
    ./devtools/aigest.nix
  ]
  ++ ygrps.optionals groups.multiversers [
    ./devtools/javascript.nix
  ];

  home.packages = with pkgs; [
    eask-cli
  ];
}
