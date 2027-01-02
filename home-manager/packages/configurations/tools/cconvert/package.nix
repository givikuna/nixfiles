{ inputs, pkgs, ... }: {
  home.packages = [
    (
      let
        sys = with pkgs; stdenv.hostPlatform.system;
      in
      (with inputs; with cconvert; packages.${sys}.default)
    )
  ];
}
