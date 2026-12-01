{ inputs, username, ... }:

{
  imports = [ inputs.home-manager.nixosModules.home-manager ];

  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
    backupFileExtension = "bak";
    sharedModules = import ../home-manager/shared-modules.nix { inherit inputs; };
    extraSpecialArgs = { inherit inputs username; };
  };
}
