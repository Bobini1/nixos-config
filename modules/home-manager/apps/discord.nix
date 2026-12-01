{ pkgs, ... }:

{
  # The Discord launcher updates settings.json at startup.
  home.packages = [ pkgs.discord ];
}
