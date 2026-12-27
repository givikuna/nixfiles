{
  inputs,
  pkgs,
  lib,
  ...
}:
let
  ryoportBase = import "${inputs.ryoku}/nix/packages/ryoport.nix" { inherit pkgs; };
  vmTools = with pkgs; [
    quickemu
    qemu
    spice-gtk
    xorriso
  ];
  gioLibs = lib.makeLibraryPath (
    with pkgs;
    [
      vulkan-loader
      libGL
      libglvnd
      wayland
      libxkbcommon
      libx11
      libxcursor
      libxfixes
      libxi
      libxrandr
      libxcb
    ]
  );
in
{
  home.packages = [
    (pkgs.symlinkJoin {
      name = "ryoport-wrapped";
      paths = [ ryoportBase ];
      nativeBuildInputs = [ pkgs.makeWrapper ];
      postBuild = ''
        for bin in ryoport ryovm ryossh ryovm-mon ryovm-fetch; do
          wrapProgram "$out/bin/$bin" \
            --prefix PATH : "${lib.makeBinPath vmTools}" \
            --prefix LD_LIBRARY_PATH : "${gioLibs}"
        done
      '';
    })
  ]
  ++ vmTools;
}
