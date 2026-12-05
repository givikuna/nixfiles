{ lib, groups, ... }: {
  config = lib.mkIf (groups.flatpakkers && groups.desktopers) {
    services.flatpak.packages = [
      "com.brave.Browser"
    ];
  };
}
