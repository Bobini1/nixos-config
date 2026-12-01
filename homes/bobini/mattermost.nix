{
  config,
  inputs,
  pkgs,
  ...
}:

{
  home.activation.seedMattermostServers =
    inputs.home-manager.lib.hm.dag.entryAfter [ "writeBoundary" ]
      ''
        mattermostDir=${config.xdg.configHome}/Mattermost
        if [ ! -e "$mattermostDir/config.json" ]; then
          run mkdir -p -m 700 "$mattermostDir"
          run cp --no-clobber ${
            pkgs.writeText "mattermost-config.json" (
              builtins.toJSON {
                version = 4;
                servers = [
                  {
                    name = "Razem";
                    url = "https://most.partiarazem.pl/";
                    order = 0;
                  }
                  {
                    name = "Mattermost IT";
                    url = "https://it.venceremos.eu/";
                    order = 1;
                  }
                ];
              }
            )
          } "$mattermostDir/config.json"
        fi
      '';
}
