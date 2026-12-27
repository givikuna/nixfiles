{ ygrps, groups, ... }:
ygrps.mk-if groups.wyrteners {
  multiverse.pins = {
    ollama = "0.40.0";
    ollama-cuda = "0.40.0";
  };
}
