{
  pkgs,
  ...
}:
{
  imports = [
    # ./modules/sls-steam.nix
  ];

  programs.steam = {
    enable = true;
    remotePlay.openFirewall = true;
    localNetworkGameTransfers.openFirewall = true;
    platformOptimizations.enable = true;

    package = pkgs.steam.override {
      buildFHSEnv =
        args:
        pkgs.buildFHSEnv (
          args
          // {
            extraBuildCommands = (args.extraBuildCommands or "") + ''
              rm -f $out/usr/sbin/ldconfig
              cp ${pkgs.glibc.bin}/bin/ldconfig $out/usr/sbin/ldconfig
            '';
          }
        );
    };
  };

  # might wanna add `nvidia-offload gamemoderun mangohud %command%` as the game's launch options on steam
}
