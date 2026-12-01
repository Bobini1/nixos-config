{ inputs, ... }:

{
  imports = [ inputs.nix-colors.homeManagerModules.default ];

  colorScheme = inputs.nix-colors.colorSchemes.gruvbox-dark-medium;

  stylix = {
    enable = true;
    targets.firefox.profileNames = [ "default" ];
    targets.kitty.variant256Colors = true;
  };
}
