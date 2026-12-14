{
  groups,
  ygrps,
  ...
}:
ygrps.mk-if groups.mwauners {
  programs.mwaune = {
    enable = true;

    gitRemote = {
      provider = "github";
      url = "https://github.com/givikuna/mwaune-vault-1.git";
      encrypted = true;
      passwordFile = "/run/ynternals/mwaune-vault-1-sec";
    };

    dataDir = "~/Books/.mwaune";

    theme = "gruvbox";

    customGenres = [
      "type-theory"
      "set-theory"
      "category-theory"
      "zfc-set-theory"
      "lambda-calculus"
      "programming"
      "functional-programming"
      "computer-science"
      "artificial-intelligence"
      "graph-theory"
      "lisp-lang"
      "racket-lang"
      "typed-racket"
      "rhombus-lang"
      "cybersecurity"
      "simply-typed-lambda-calculus"
      "dependent-type-theory"
      "martin-lof-type-theory"
      "abstract-algebra"
      "linear-algebra"
      "group-theory"
      "ring-theory"
      "game-theory"
      "haskell"
      "idris"
      "idris2"
      "type-driven-development"
      "test-driven-development"
      "software-development"
      "nix"
      "package-management"
      "compilers"
      "programming-languages"
    ];

    customTypes = [
      "thesis"
      "manual"
    ];

    calmModeDefault = false;
    autoExtractMetadata = true;
  };
}
