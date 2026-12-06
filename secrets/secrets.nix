# agenix: who can decrypt each secret. Host keys were generated before
# install and placed on each machine by nixos-anywhere (--extra-files).
let
  craig = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIOrDtLXrygEh0uessk5PifLw+t6SDKJz08w6u9iQxMpo";

  vex-server = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIDDD5/zXtYsgVXYi1X+MlNZDmTpi5uukja/ThNo3i0LQ";
  vex-client = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIECmz5lx3TGsbhPmJKli8xFD27Frsl4JyEQxjo4C6f+r";
  all = [
    vex-server
    vex-client
  ];
in
{
  "cache-key.age".publicKeys = [
    craig
    vex-server
  ];
  "tailscale-key.age".publicKeys = [ craig ] ++ all;
}
