{
  ygrps,
  inputs,
  ...
}:
{
  imports = [
    # ============================================
    #               PLASMA MANAGER
    # ============================================
    {
      home-manager.sharedModules = [
        inputs.plasma-manager.homeModules.plasma-manager
      ];
    }
  ]
  ++ ygrps.select-lists {
    neocosmiccers = [
      # ============================================
      #               COSMIC MANAGER
      # ============================================
      {
        home-manager.sharedModules = [
          inputs.cosmic-manager.homeManagerModules.cosmic-manager
        ];
      }
    ];

    nix-gamers = [
      # ============================================
      #                   GAMING
      # ============================================
      inputs.nix-gaming.nixosModules.platformOptimizations
      inputs.nix-gaming.nixosModules.wine
      inputs.nix-gaming.nixosModules.pipewireLowLatency
    ];

    ryokuers = [
      # ============================================
      #                   RYOKU
      # ============================================
      inputs.ryoku.nixosModules.default
    ];

    flatpakkers = [
      # ============================================
      #                  FLATPAKS
      # ============================================
      inputs.nix-flatpak.nixosModules.nix-flatpak
      {
        home-manager.sharedModules = [
          inputs.nix-flatpak.homeManagerModules.nix-flatpak
        ];
      }
    ];

    mwauners = [
      # ============================================
      #                  MWAUNE
      # ============================================
      {
        home-manager.sharedModules = [
          inputs.mwaune.homeManagerModules.default
        ];
      }
    ];

    xiuers = [
      # ============================================
      #                      XIU
      # ============================================
      inputs.xiu.nixosModules.default
      {
        home-manager.sharedModules = [
          inputs.xiu.homeManagerModules.default
        ];
      }
    ];
  };
}
