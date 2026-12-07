{
  description = "Vex fleet test: a server that builds and caches, a client that deploys from it";

  inputs.vex.url = "github:CRBroughton/vex/feat/fleet-platform";

  outputs =
    { self, vex, ... }:
    {
      # Every hosts/<name>/vex.json is a machine: vex join adds one.
      nixosConfigurations = vex.osLib.mkFleet { inherit self; };
    };
}
