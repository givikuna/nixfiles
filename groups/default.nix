{
  groups = {
    wyrteners = {
      members = [ ];
    };

    waydroiders = {
      members = [
        "minotaur"
        "pilgrim"
      ];
      enforces = [
        "desktopers"
      ];
    };

    imbaers = {
      members = [ ];
    };

    guixers = {
      members = [
        "minotaur"
        "pilgrim"
      ];
      enforces = [ ];
    };

    flatpakkers = {
      members = [
        "minotaur"
        "pilgrim"
      ];
      enforces = [
        "desktopers"
      ];
    };

    boxers = {
      members = [
        "minotaur"
        "pilgrim"
      ];
      enforces = [
        "desktopers"
      ];
    };

    proton-vpners = {
      members = [
        "minotaur"
        "pilgrim"
      ];
      enforces = [
        "desktopers"
      ];
    };

    davinciers = {
      members = [
        # "minotaur"
      ];
      enforces = [
        "desktopers"
      ];
    };
    seraphimers = {
      members = [
        # "minotaur"
        # "pilgrim"
        # "orion"
      ];
    };

    seraphim-lighthouses = {
      members = [
        # "hammond"
      ];
      enforces = [
        "serverers"
      ];
    };

    systemd-booters = {
      members = [
        "minotaur"
        "pilgrim"
        "orion"
      ];
    };

    grubbers = {
      members = [
        # "hammond"
      ];
    };

    gpu-screen-recorderers = {
      members = [
        "minotaur"
      ];
      enforces = [
        "desktopers"
        "nix-gamers"
      ];
    };

    rewinders = {
      members = [
        # "minotaur"
      ];
      enforces = [
        "desktopers"
      ];
    };

    ekapkgers = {
      members = [
        # "minotaur"
      ];
    };

    gvpkgers = {
      members = [
        "minotaur"
        "pilgrim"
      ];
    };

    evixers = {
      members = [
        # "minotaur"
        # "pilgrim"
      ];
    };

    grammers = {
      members = [
        "minotaur"
      ];
      enforces = [
        "desktopers"
      ];
    };

    hyprgruvboxers = {
      members = [
        "minotaur"
        "pilgrim"
        # "colossus"
      ];
      enforces = [
        "hyprlanders"
        "desktopers"
        "waylanders"
      ];
    };

    gnomecatters = {
      members = [
        # "pilgrim"
      ];
      enforces = [
        "desktopers"
        "waylanders"
      ];
    };

    plasmacatters = {
      members = [
        # "pilgrim"
      ];
      enforces = [
        "desktopers"
        "waylanders"
      ];
    };

    neocosmiccers = {
      members = [
        # "pilgrim"
      ];
      enforces = [
        "desktopers"
        "waylanders"
      ];
    };

    ryokuers = {
      members = [
        # "pilgrim"
      ];
      enforces = [
        "desktopers"
        "waylanders"
      ];
    };

    dockerers = {
      members = [
        "pilgrim"
        "minotaur"
      ];
    };

    glistixers = {
      members = [
        #
      ];
    };

    multiversers = {
      members = [
        "minotaur"
        "pilgrim"
        # "orion"
        # "hammond"
        # "nomad"
        # "colossus"
      ];
    };

    nix-gamers = {
      members = [
        "minotaur"
        "pilgrim"
      ];
      enforces = [
        "desktopers"
      ];
    };

    determinaters = [
      #
    ];

    resume-workers = {
      members = [
        "minotaur"
        "pilgrim"
      ];
      enforces = [
        "desktopers"
      ];
    };

    torrers = [
      # "minotaur"
    ];

    aigesters = {
      members = [
        "minotaur"
        "pilgrim"
      ];
    };

    lenovo-legioners = [
      # "minotaur"
    ];

    waylanders = {
      members = [
        "minotaur"
        "pilgrim"
      ];
      enforces = [
        "desktopers"
      ];
    };

    desktopers = {
      members = [
        "minotaur"
        "pilgrim"
        # "colossus"
      ];
      excludes = [
        "serverers"
      ];
    };

    serverers = {
      members = [
        "orion"
      ];
    };

    hyprlanders = {
      members = [
        "minotaur"
        "pilgrim"
      ];
      enforces = [
        "desktopers"
      ];
    };

    sls-steamers = {
      members = [
        # "minotaur"
      ];
      enforces = [
        "steamers"
      ];
    };

    steamers = {
      members = [
        "minotaur"
        "pilgrim"
      ];
      enforces = [
        "desktopers"
      ];
    };

    gnomeadwaitaers = {
      members = [ ];
      enforces = [
        "desktopers"
      ];
    };

    gitboyers = {
      members = [
        "minotaur"
        "pilgrim"
      ];
    };

    sshers = {
      members = [
        "minotaur"
        "orion"
      ];
    };

    orion-mnters = {
      members = [
        "orion"
        "minotaur"
      ];
      enforces = [
        "sshers"
      ];
    };

    mwauners = {
      members = [
        "minotaur"
      ];
      enforces = [
        "desktopers"
      ];
    };
  };
}
