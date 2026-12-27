{
  ryokupkgs,
  lib,
  groups,
  ...
}:
{
  imports = lib.optionals groups.hyprgruvboxers [
    ./themes/gruvbox.nix
  ];

  home.packages = [
    ryokupkgs.ryotunes
  ];

  systemd.user.services.ryotunesd = {
    Unit = {
      Description = "Ryotunes music daemon";
      After = [ "graphical-session.target" ];
      PartOf = [ "graphical-session.target" ];
    };
    Service = {
      ExecStart = "${ryokupkgs.ryotunes}/bin/ryotunesd";
      Restart = "on-failure";
      RestartSec = 2;
    };
    Install = {
      WantedBy = [ "graphical-session.target" ];
    };
  };
}
