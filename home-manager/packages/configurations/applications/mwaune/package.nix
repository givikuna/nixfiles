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
      url = "git@github.com:givikuna/mwaune-vault-1.git";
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
    ];

    customTypes = [
      "thesis"
      "manual"
    ];

    calmModeDefault = true;
    autoExtractMetadata = true;
  };
}
