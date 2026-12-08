# Hand-written Nix for what no Vex module covers. Written once by vex;
# tools never edit it after.
{
  boot.loader.grub.enable = true;

  # The address the machine had when it was installed (static, not DHCP).
  networking = {
    networkmanager.enable = false;
    usePredictableInterfaceNames = false;
    useDHCP = false;
    interfaces.eth0.ipv4.addresses = [
      {
        address = "206.189.118.236";
        prefixLength = 20;
      }
    ];
    defaultGateway = "206.189.112.1";
    nameservers = [
      "1.1.1.1"
      "8.8.8.8"
    ];
  };

  services.openssh.enable = true;
  users.users.root.openssh.authorizedKeys.keys = import ../../secrets/admins.nix;

  age.secrets.tailscale-key.file = ../../secrets/tailscale-key.age;
}
