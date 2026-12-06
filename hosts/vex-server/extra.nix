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
        address = "206.189.25.183";
        prefixLength = 20;
      }
    ];
    defaultGateway = "206.189.16.1";
    nameservers = [
      "1.1.1.1"
      "8.8.8.8"
    ];
  };

  services.openssh.enable = true;
  users.users.root.openssh.authorizedKeys.keys = import ../../users/craig/keys.nix;

  age.secrets = {
    cache-key.file = ../../secrets/cache-key.age;
    tailscale-key.file = ../../secrets/tailscale-key.age;
    builder-key.file = ../../secrets/builder-key.age;
  };
}
