{pkgs, ...}: {
  home.packages = with pkgs; [
    sops
    ssh-to-age
  ];

  home.sessionVariables.SOPS_AGE_KEY_CMD = "op document get 'sops age key' --vault Personal";
}
