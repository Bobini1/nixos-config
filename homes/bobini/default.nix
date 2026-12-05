{
  inputs,
  pkgs,
  ...
}:

{
  imports = [
    ../../modules/home-manager/browsers/firefox.nix
    ../../modules/home-manager/apps
    ../../modules/home-manager/apps/gaming.nix
    ./common.nix
    ../../modules/home-manager/git/gitkraken.nix
    ../../modules/home-manager/media/mpv.nix
    ../../modules/home-manager/editors
    ../../modules/home-manager/services/easyeffects.nix
    ../../modules/home-manager/desktop/plasma.nix
    ../../modules/home-manager/desktop/theme.nix
    ./mattermost.nix
  ];

  age.identityPaths = [ "~/.ssh/id_ed25519" ];

  home.packages = with pkgs; [
    nvtop
    wl-clipboard
    distrobox
    nicotine-plus
    obs-studio
    lutgen
    strawberry
    gimp
    mattermost-desktop
    inputs.rhythmgame.packages.${stdenv.hostPlatform.system}.default
    kdePackages.kirigami-gallery
  ];

  dconf.settings."org/virt-manager/virt-manager/connections" = {
    autoconnect = [ "qemu:///system" ];
    uris = [ "qemu:///system" ];
  };
}
