{
  inputs,
  pkgs,
  username,
  ...
}:

{
  imports = [
    ../../modules/home-manager/browsers/firefox.nix
    ../../modules/home-manager/apps
    ../../modules/home-manager/apps/gaming.nix
    ../../modules/home-manager/git
    ../../modules/home-manager/media/mpv.nix
    ../../modules/home-manager/editors
    ../../modules/home-manager/shell
    ../../modules/home-manager/services/easyeffects.nix
    ../../modules/home-manager/services/gpg-agent.nix
    ../../modules/home-manager/desktop/plasma.nix
    ../../modules/home-manager/desktop/theme.nix
    ./mattermost.nix
  ];

  age.identityPaths = [ "~/.ssh/id_ed25519" ];

  home.username = username;
  home.homeDirectory = "/home/${username}";
  # Keep the release used to create this profile.
  home.stateVersion = "25.05";

  programs.home-manager.enable = true;
  home.packages = with pkgs; [
    nvtop
    ffmpeg
    cargo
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

  programs.git.settings.user = {
    name = "Tomasz Kalisiak";
    email = "tomasz.kalisiak3@gmail.com";
  };

  dconf.settings."org/virt-manager/virt-manager/connections" = {
    autoconnect = [ "qemu:///system" ];
    uris = [ "qemu:///system" ];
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
