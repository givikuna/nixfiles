{
  pkgs,
  ryokupkgs,
  ...
}:
let
  ryofilesBin = pkgs.writeShellScript "ryofiles" ''
    unset QT_STYLE_OVERRIDE QT_QPA_PLATFORMTHEME __GLX_VENDOR_LIBRARY_NAME
    export QT_QUICK_BACKEND=software
    if [ -n "''${1:-}" ]; then
      export RYOFILES_OPEN="$(${pkgs.coreutils}/bin/realpath -s -- "$1")"
    fi
    exec ${ryokupkgs.ryofiles.qsWrapper}/bin/ryofiles-qs \
      -p ${ryokupkgs.ryofiles}/share/ryofiles/quickshell
  '';
in
{
  home.packages = [
    (pkgs.symlinkJoin {
      name = "ryofiles-wrapped";
      paths = [ ryokupkgs.ryofiles ];
      postBuild = ''
        rm -f "$out/bin/ryofiles"
        ln -s "${ryofilesBin}" "$out/bin/ryofiles"

        if [ -d "$out/share/applications" ]; then
          rm -rf "$out/share/applications"
          cp -r "${ryokupkgs.ryofiles}/share/applications" "$out/share/applications"
          chmod -R u+w "$out/share/applications"
          for f in "$out"/share/applications/*.desktop; do
            [ -f "$f" ] || continue
            substituteInPlace "$f" --replace-quiet "${ryokupkgs.ryofiles}/bin/ryofiles" "$out/bin/ryofiles"
          done
        fi
      '';
    })
  ];
}
