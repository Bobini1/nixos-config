{ username, inputs, ... }:

{
  imports = [
    ./hardware-configuration.nix
    ./configuration.nix
    ./slskd.nix
    ../../modules/nixos/base.nix
    ../../modules/nixos/nix.nix
    ../../modules/nixos/fonts.nix
    ../../modules/nixos/services/tailscale.nix
    ../../modules/nixos/services/fwupd.nix
    ../../modules/nixos/services/ssh.nix
    ../../modules/nixos/graphics/amd.nix
    ../../modules/nixos/desktop/stylix.nix
    ../../modules/nixos/desktop/plasma.nix
    ../../modules/nixos/services/pipewire.nix
    ../../modules/nixos/programs/steam.nix
    ../../modules/nixos/common.nix
  ];

  home-manager.sharedModules = [ inputs.plasma-manager.homeModules.plasma-manager ];
  home-manager.users.${username}.imports = [ ../../homes/bobini ];
}
