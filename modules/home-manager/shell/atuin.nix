{
  programs.atuin = {
    enable = true;
    enableNushellIntegration = true;
    flags = [
      "--disable-up-arrow"
    ];
    settings = {
      auto_sync = false;
      search_mode = "prefix";
      style = "compact";
      history_filter = [
        "^clear"
        "^exit"
        "^atuin"
      ];
    };
  };
}
