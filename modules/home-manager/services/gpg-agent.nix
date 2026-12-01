{
  programs.gpg.enable = true;

  # NixOS supplies the SSH socket and login environment for the agent.
  services.gpg-agent = {
    enable = true;
    enableNushellIntegration = true;
  };
}
