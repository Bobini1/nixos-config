{
  pkgs,
  config,
  username,
  lib,
  ...
}:
{
  boot = {
    loader = {
      systemd-boot = {
        enable = true;
        edk2-uefi-shell.enable = true;
        windows."11".efiDeviceHandle = "HD1b";
        configurationLimit = 20;
      };
      efi = {
        canTouchEfiVariables = true;
      };
      timeout = 15;
    };
    # Add support for Windows partitions
    supportedFilesystems = [ "ntfs" ];
  };

  boot.kernelPackages = pkgs.linuxPackages_latest;
  boot.kernelPatches = [
    {
      # AMD DRM issue 5339. Remove once the kernel handles RGBA8888 scanout.
      name = "amdgpu-stop-advertising-unsupported-rgba8888";
      patch = pkgs.writeText "amdgpu-rgba8888.patch" ''
        --- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_plane.c
        +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_plane.c
        @@ -54 +53,0 @@ static const uint32_t rgb_formats[] = {
        -	DRM_FORMAT_RGBA8888,
        @@ -71 +69,0 @@ static const uint32_t overlay_formats[] = {
        -	DRM_FORMAT_RGBA8888,
      '';
    }
  ];

  boot.kernel.sysctl."kernel.yama.ptrace_scope" = lib.mkOverride 500 0;

  powerManagement = {
    enable = true;
    powertop.enable = false;
    cpuFreqGovernor = "ondemand";
  };

  hardware = {
    cpu.amd.updateMicrocode = true;

    graphics = {
      extraPackages = with pkgs; [
        libva-vdpau-driver
      ];
    };
    bluetooth.enable = true;
  };

  programs.gamescope.env.__GLX_VENDOR_LIBRARY_NAME = "amdgpu";

  environment.etc."codex/config.toml".text = ''
    default_permissions = ":danger-full-access"
    approval_policy = "never"
  '';

  services.xserver = {
    videoDrivers = [ "amdgpu" ];
    # Set the refresh rate for the monitor
    config = ''
      Section "Monitor"
        Identifier "DP-0"
        Option "PreferredMode" "2560x1440_143.98"
        Option "RefreshRate" "143.98"
      EndSection
    '';
  };
  services.libinput = {
    enable = true;
    mouse.accelProfile = "flat";
  };

  networking = {
    hostName = "bobini";
    networkmanager = {
      enable = true;
      wifi.macAddress = "random";
    };
    firewall = {
      allowedTCPPorts = [
        22
        24070
        25565
      ];
      allowedUDPPorts = [
        22
        24070
      ];
      enable = true;
    };
  };

  users.users.${username} = {
    createHome = true;
    isNormalUser = true;
    initialPassword = "nix";
    extraGroups = [
      "wheel"
      "storage"
      "networkmanager"
      "libvirtd"
      "docker"
      "adbusers"
    ];
    packages = with pkgs; [ libz ];
  };

  # KWallet PAM needs the password supplied at the SDDM sign-in screen.
  services.displayManager.autoLogin.enable = false;

  environment.variables = {
    MANPAGER = "less -FR";
    PULSE_LATENCY_MSEC = "50";
  };

  environment.systemPackages = with pkgs; [
    config.services.pipewire.package.jack
    openrgb-with-all-plugins # Desktop client with plugins, alongside the SDK server.
    timeshift
    kdePackages.polkit-kde-agent-1
    kdePackages.ksystemlog
    gparted
    android-tools
  ];

  services.hardware.openrgb = {
    enable = true;
    motherboard = "amd";
  };

  virtualisation = {
    libvirtd = {
      enable = true;
      qemu = {
        swtpm.enable = true;
      };
    };
    docker = {
      enable = true;
      enableOnBoot = true;
    };
  };

  programs.virt-manager.enable = true;

  # Keep the release used for the initial installation.
  system.stateVersion = "25.05";
}
