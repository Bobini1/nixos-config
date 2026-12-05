{
  inputs,
  username,
  pkgs,
  ...
}:

{
  imports = [
    inputs.nixos-wsl.nixosModules.default
    ../../modules/nixos/common.nix
    inputs.stylix.nixosModules.stylix
  ];

  wsl.enable = true;
  wsl.docker-desktop.enable = true;
  wsl.defaultUser = username;
  networking.hostName = "BOBINI-PC";
  system.stateVersion = "25.05";
  # WSL opens terminals directly and has no virtual console on tty1.
  systemd.services."getty@tty1".enable = false;

  stylix = {
    enable = true;
    autoEnable = false;
    base16Scheme = import ../../assets/colorschemes/milk-insider.nix;
  };

  # Root needs Git to rebuild this flake from the user checkout.
  programs.git.enable = true;
  programs.nano.enable = true;
  programs.gnupg.agent.pinentryPackage = pkgs.pinentry-curses;
  home-manager.users.${username}.imports = [ ../../homes/bobini/wsl.nix ];
}
