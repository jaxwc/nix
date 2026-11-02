{
  config,
  rex,
  ...
}: {
  imports = [rex.homeManagerModules.default];

  # The app (and its embedded server) still comes from the DMG and updates itself.
  # This installs the matching CLI, the xterm-rex terminfo entry, and the ssh guard.
  programs.rex.enable = true;

  xdg.configFile."rex/init.lua" = {
    force = true;
    source = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/.config/nix/home/config/rex/init.lua";
  };
}
