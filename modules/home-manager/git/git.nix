{
  programs.git = {
    enable = true;
    settings = {
      init.defaultBranch = "master";
      rebase = {
        autoSquash = true;
        autoStash = true;
      };
      rerere = {
        autoupdate = true;
        enabled = true;
      };
      push.autoSetupRemote = true;
    };
    ignores = [
      ".direnv/"
      "result"
    ];
  };
}
