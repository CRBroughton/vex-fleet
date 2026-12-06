{
  description = "Vex fleet test: a server that builds and caches, a client that deploys from it";

  inputs.vex.url = "github:CRBroughton/vex/feat/fleet-platform";

  outputs =
    { self, vex, ... }:
    let
      host = hostname: vex.osLib.mkHost { inherit self hostname; };
    in
    {
      nixosConfigurations = {
        vex-server = host "vex-server";
        vex-client = host "vex-client";
      };
    };
}
