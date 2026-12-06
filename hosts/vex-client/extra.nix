# Hand-written Nix for what no Vex module covers. Tools never edit this file.
{
  boot.loader.grub.enable = true;

  # DigitalOcean gives static addresses (read from the droplet before install).
  networking = {
    networkmanager.enable = false;
    usePredictableInterfaceNames = false;
    useDHCP = false;
    interfaces.eth0.ipv4.addresses = [
      {
        address = "167.99.84.48";
        prefixLength = 20;
      }
    ];
    defaultGateway = "167.99.80.1";
    nameservers = [
      "1.1.1.1"
      "8.8.8.8"
    ];
  };

  services.openssh.enable = true;
  users.users.root.openssh.authorizedKeys.keys = import ../../users/craig/keys.nix;

  age.secrets.tailscale-key.file = ../../secrets/tailscale-key.age;

  # Loop test: deployed by push, removed by `just rollback`.
  environment.etc."vex-loop".text = "deployed by push, after the server built it\n";
}
