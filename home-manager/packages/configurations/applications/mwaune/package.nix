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
      url = "github.com/givikuna/mwaune-vault-1.git";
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
    ];

    customTypes = [
      "thesis"
      "manual"
    ];

    calmModeDefault = true;
    autoExtractMetadata = true;
  };
}
