{
  programs.plasma = {
    enable = true;
    # Plasma Manager's panels option resets the entire applet layout.
    startup.desktopScript.taskbarsOnAllScreens = {
      runAlways = true;
      text = ''
        const taskManager = "org.kde.plasma.icontasks";
        const taskbars = panels().filter(panel =>
          panel.location === "bottom" && panel.widgets().some(widget => widget.type === taskManager)
        );
        const source = taskbars.find(panel => panel.screen === 0) || taskbars[0];
        if (source) {
          const widgets = source.widgets();
          for (let screen = 0; screen < screenCount; screen++) {
            if (taskbars.some(panel => panel.screen === screen)) continue;

            const panel = new Panel();
            panel.screen = screen;
            panel.location = source.location;
            panel.height = source.height;
            panel.floating = source.floating;
            panel.hiding = source.hiding;

            for (const widget of widgets) {
              const copy = panel.addWidget(widget.type);
              if (widget.type === taskManager) {
                widget.currentConfigGroup = ["General"];
                copy.currentConfigGroup = ["General"];
                const launchers = widget.readConfig("launchers");
                if (launchers) copy.writeConfig("launchers", launchers);
                copy.reloadConfig();
              }
            }
          }
        }
      '';
    };
    configFile.kded5rc = {
      "Module-gtkconfig"."autoload" = false;
    };
    powerdevil = {
      AC = {
        autoSuspend = {
          action = "nothing";
        };
        turnOffDisplay = {
          idleTimeout = "never";
        };
        dimDisplay.enable = false;
      };
    };
    kscreenlocker = {
      autoLock = false;
      timeout = 0;
    };
  };
}
