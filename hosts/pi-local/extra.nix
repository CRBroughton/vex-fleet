# Hand-written Nix for what no Vex module covers. Written once by vex;
# tools never edit it after.
{

  services.openssh.enable = true;
  users.users.root.openssh.authorizedKeys.keys = import ../../secrets/admins.nix;

  age.secrets.tailscale-key.file = ../../secrets/tailscale-key.age;
  age.secrets.calendar-users = {
    file = ../../secrets/calendar-users.age;
    owner = "radicale";
  };
}
