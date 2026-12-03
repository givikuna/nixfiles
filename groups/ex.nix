{
  groups = {
    desktopers = {
      members = [
        "minotaur"
        "pilgrim"
      ];
      enforces = [ ];
      excludes = [
        "server" # if in group desktopers, cannot be in servers, otherwise won't evaluate and it'll scream at you
      ];
    };
    nix-gamers = {
      members = [
        "minotaur"
        "pilgrim"
      ];
      enforces = [
        "desktopers" # if a host is of member nix-gamers then it is automatically part of desktopers.
      ];
    };
  };
}
