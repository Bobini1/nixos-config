{
  inputs,
  pkgs,
  username,
  ...
}:

{
  imports = [ ./home-manager.nix ];

  programs.nix-ld.enable = true;
  environment.variables.EDITOR = "emacs";
  environment.sessionVariables.FLAKE = "/home/${username}/nixos-config";
  nixpkgs.config.allowUnfree = true;
  nix.package = pkgs.lix;
  nix.nixPath = [ "nixpkgs=${inputs.nixpkgs}" ];
  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  environment.systemPackages = with pkgs; [
    inputs.agenix.packages.${stdenv.hostPlatform.system}.default
    nh
    nixfmt
    nixd
    nix-inspect
    nix-output-monitor
  ];

  time.timeZone = "Europe/Warsaw";

  i18n = {
    defaultLocale = "pl_PL.UTF-8";
    extraLocaleSettings = {
      LC_ADDRESS = "pl_PL.UTF-8";
      LC_IDENTIFICATION = "pl_PL.UTF-8";
      LC_MEASUREMENT = "pl_PL.UTF-8";
      LC_MONETARY = "pl_PL.UTF-8";
      LC_NAME = "pl_PL.UTF-8";
      LC_NUMERIC = "pl_PL.UTF-8";
      LC_PAPER = "pl_PL.UTF-8";
      LC_TELEPHONE = "pl_PL.UTF-8";
      LC_TIME = "pl_PL.UTF-8";
    };
  };

  programs.java = {
    enable = true;
    package = pkgs.openjdk17;
  };

  programs.gnupg.agent = {
    enable = true;
    enableSSHSupport = true;
  };
}
