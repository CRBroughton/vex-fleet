{ pkgs, ... }:
{
  users.users.craig = {
    isNormalUser = true;
    extraGroups = [ "wheel" ];
    shell = pkgs.fish;
    openssh.authorizedKeys.keys = import ./keys.nix;
  };
  # Key-only SSH; no password to set on a test box.
  security.sudo.wheelNeedsPassword = false;
}
