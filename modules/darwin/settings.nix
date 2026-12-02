{
  pkgs,
  user,
  ...
}: {
  nix.enable = false;
  nixpkgs.config.allowUnfree = true;
  nixpkgs.hostPlatform = "aarch64-darwin";
  system.primaryUser = user;
  users.users.${user} = {
    home = "/Users/${user}";
    shell = pkgs.fish;
  };
  programs.fish.enable = true;
  environment.shells = [pkgs.fish];

  launchd.user.envVariables.PATH = "/etc/profiles/per-user/${user}/bin:/run/current-system/sw/bin:/usr/bin:/bin:/usr/sbin:/sbin";
  launchd.user.envVariables.NODE_EXTRA_CA_CERTS = "/etc/ssl/certs/ca-certificates.crt";

  security.pam.services.sudo_local = {
    touchIdAuth = true;
    reattach = true;
  };

  system.stateVersion = 6;
}
