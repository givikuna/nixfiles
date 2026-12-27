{ inputs, ygrps-eval, ... }:
{
  hostname,
  type ? "desktop",
  username ? "givik",
  system ? "x86_64-linux",
  version ? "unknown",
  ekapkgs,
  gvpkgs,
  ryokupkgs,
}:
inputs.nixpkgs.lib.nixosSystem {
  # for-host returns { groups = <flags>; ygrps = <lib>; }
  specialArgs = (ygrps-eval.for-host hostname) // {
    inherit
      inputs
      username
      version
      hostname
      ekapkgs
      ryokupkgs
      ;
    aigest = inputs.aigest;
  };

  system = system;

  modules = [
    # ============================================
    #                     SYSTEM
    # ============================================

    ../../hosts/${hostname}/configuration.nix

    {
      system.nixos.label = "seraphim-${version}";

      environment.etc."seraphim-version".text = version;
    }

    ./modules/common.nix

    (./modules + "/${type}-common.nix")

    # ============================================
    #               HOME MANAGER
    # ============================================

    inputs.home-manager.nixosModules.home-manager

    {
      home-manager = {
        useGlobalPkgs = true;
        useUserPackages = true;
        backupFileExtension = "backup";

        extraSpecialArgs = {
          inherit inputs username hostname;
          host-name = hostname;
          ekapkgs = ekapkgs;
          gvpkgs = gvpkgs;
          ryokupkgs = ryokupkgs;
        };

        users.${username} = import ../../home-manager/hosts/${hostname}.nix;
      };
    }

    # ============================================
    #                 HOST GROUPS
    # ============================================

    inputs.ygrps.nixosModules.home-bridge
  ];
}
