{ pkgs, username, ... }:

{
  imports = [
    ../../modules/home-manager/git
    ../../modules/home-manager/shell
    ../../modules/home-manager/services/gpg-agent.nix
    ../../modules/home-manager/editors/codex.nix
    ../../modules/home-manager/editors/emacs.nix
  ];

  home.username = username;
  home.homeDirectory = "/home/${username}";
  # Keep the release used to create this profile.
  home.stateVersion = "25.05";

  programs.home-manager.enable = true;
  home.packages = with pkgs; [
    aria2 # yt-dlp uses aria2c as its external downloader.
    ffmpeg
    cargo
  ];

  programs.git.settings.user = {
    name = "Tomasz Kalisiak";
    email = "tomasz.kalisiak3@gmail.com";
  };

  programs.pandoc.enable = true;

  home.sessionVariables = {
    MANPAGER = "sh -c 'col -bx | bat -l man -p'";
    MANROFFOPT = "-c";
  };

  programs.yt-dlp = {
    enable = true;
    settings = {
      embed-thumbnail = true;
      embed-subs = true;
      sub-langs = "all";
      downloader = "aria2c";
      downloader-args = "aria2c:'-c -x8 -s8 -k1M'";
    };
  };
}
