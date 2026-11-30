{
  pkgs,
  inputs,
  ...
}: {
  home.packages = with pkgs; [
    jetbrains.clion
  ];
}
