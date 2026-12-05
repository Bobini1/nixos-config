{ pkgs, ... }:

{
  imports = [ ./common.nix ];

  programs.btop.package = pkgs.btop;
  programs.starship.settings.palette = "base16";
  programs.doom-emacs.emacs = pkgs.emacs-nox;
  services.emacs.enable = false;

  # Keep Bash for non-interactive commands and start Nu in WSL terminals.
  programs.bash.initExtra = ''
    if [[ -t 0 && -z "$BASH_EXECUTION_STRING" && -z "$NUSHELL_VERSION" && $SHLVL -le 1 ]]; then
      exec nu
    fi
  '';
}
