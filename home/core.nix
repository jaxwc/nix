{user, ...}: {
  home.username = user;
  home.homeDirectory = "/Users/${user}";
  home.stateVersion = "24.11";

  home.file.".hushlogin".text = "";

  targets.darwin.linkApps.enable = false;
  targets.darwin.copyApps.enable = true;

  programs.home-manager.enable = true;
}
