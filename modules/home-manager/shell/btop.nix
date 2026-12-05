{ pkgs, lib, ... }:
{
  programs.btop = {
    enable = true;
    package = lib.mkDefault (pkgs.btop.override { cudaSupport = true; });
    settings = {
      theme_background = false;
      proc_sorting = "memory";
      rounded_corners = false;
    };
  };
}
