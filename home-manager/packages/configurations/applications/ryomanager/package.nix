{
  inputs,
  pkgs,
  ...
}:
let
  ryomanager = import "${inputs.ryoku}/nix/packages/ryomanager.nix" { inherit pkgs; };
in
{
  home.packages = [
    (pkgs.symlinkJoin {
      name = "ryomanager-wrapped";
      paths = [ ryomanager ];
      nativeBuildInputs = [ pkgs.makeWrapper ];
      postBuild = ''
        for bin in ryomanager ryoku-manager; do
          if [ -e "$out/bin/$bin" ]; then
            wrapProgram "$out/bin/$bin" \
              --unset QT_STYLE_OVERRIDE \
              --unset QT_QPA_PLATFORMTHEME \
              --set QT_QUICK_BACKEND software
          fi
        done

        if [ -d "$out/share/applications" ]; then
          rm -rf "$out/share/applications"
          cp -r "${ryomanager}/share/applications" "$out/share/applications"
          chmod -R u+w "$out/share/applications"
          for f in "$out"/share/applications/*.desktop; do
            [ -f "$f" ] || continue
            substituteInPlace "$f" --replace-quiet "${ryomanager}/bin/" "$out/bin/"
          done
        fi
      '';
    })
  ];
}
