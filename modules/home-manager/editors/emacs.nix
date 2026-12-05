{ pkgs, lib, ... }:

{
  home.packages = with pkgs; [
    aspell
  ];

  programs.doom-emacs = {
    enable = true;
    doomDir = ./.doom.d;
    emacs = lib.mkDefault pkgs.emacs-unstable;
    extraPackages =
      epkgs: with epkgs; [
        vterm-toggle
        vterm
      ];
  };

  services.emacs = {
    enable = lib.mkDefault true;
    client.enable = true;
    startWithUserSession = "graphical";
  };
}
