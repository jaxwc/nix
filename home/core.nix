{
  lib,
  user,
  ...
}: {
  home.username = user;
  home.homeDirectory = "/Users/${user}";
  home.stateVersion = "24.11";

  home.file.".hushlogin".text = "";

  home.file.".npmrc".text = "ignore-scripts=true\n";

  home.activation.developerDir = lib.hm.dag.entryAfter ["writeBoundary"] ''
    run mkdir -pm 700 "$HOME/Developer"
  '';

  targets.darwin.linkApps.enable = false;
  targets.darwin.copyApps.enable = true;

  programs.home-manager.enable = true;
}
