{
  ygrps,
  inputs,
  ...
}:
{
  imports = [
    # ============================================
    #               CHAOTIC NYX
    # ============================================

    inputs.chaotic.nixosModules.default

    # ============================================
    #                  YSYLDUR
    # ============================================

    # chaotic is already being imported
    inputs.ysyldur.nixosModules.default

    # ============================================
    #                  TOPOLOGY
    # ============================================

    inputs.nix-topology.nixosModules.default
    {
      nixpkgs.overlays = [
        inputs.nix-topology.overlays.default
      ];
    }

    # ============================================
    #                  NUR
    # ============================================

    {
      nixpkgs.overlays = [
        inputs.nur.overlays.default
      ];
    }

    # ============================================
    #               CONSTANTS
    # ============================================

    inputs.nixtants.nixosModules.default

    ../../../nixtants

    {
      home-manager.sharedModules = [
        inputs.nixtants.homeModules.default
        ../../../nixtants
      ];
    }

    # ============================================
    #               SECRETS
    # ============================================

    inputs.agenix.nixosModules.default

    inputs.ynternals.nixosModules.default

    #
  ]
  ++ ygrps.select-lists {
    multiversers = [
      # ============================================
      #                MULTIVERSE
      # ============================================
      inputs.multiverse.nixosModules.default
      {
        home-manager.sharedModules = with inputs.multiverse; [ homeManagerModules.default ];
      }
    ];

    glistixers = [
      # ============================================
      #                  GLISTIX
      # ============================================
      # { nixpkgs.overlays = [ inputs.glistix.overlays.default ]; }
    ];

    rewinders = [
      # ============================================
      #                  REWIND
      # ============================================
      inputs.rewind.nixosModules.default
    ];

    evixers = [
      # ============================================
      #                     EVIX
      # ============================================
      inputs.evix.nixosModules.default
    ];

    determinaters = [
      # ============================================
      #                  Determinate
      # ============================================
      # inputs.determinate.nixosModules.default
    ];

    guixers = [
      # ============================================
      #                  GUIX
      # ============================================
      {
        nixpkgs.overlays = [ inputs.guixpkgs.overlays.default ];
        nix.settings = {
          extra-substituters = [ "https://guixpkgs.cachix.org" ];
          extra-trusted-public-keys = [
            "guixpkgs.cachix.org-1:rM4xwCs5NUy+FcCKkiWP/CmRaSVxxDPaKWZvM1bRopg="
          ];
        };
      }
    ];

    aigesters = [
      # ============================================
      #                  AIGEST
      # ============================================
      { nixpkgs.overlays = [ inputs.aigest.overlays.default ]; }
    ];

    factorsealers = [
      # ============================================
      #                  Factorseal
      # ============================================
      inputs.factorseal.nixosModules.factorseal
    ];

    ietsers = [
      inputs.iets.nixosModules.default
    ];
  };
}
