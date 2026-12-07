{ inputs, ... }: {
  imports = [ inputs.nixarr.nixosModules.default ];

  nixarr = {
    enable = true;
    mediaDir = "/mnt/data/library";
    stateDir = "/mnt/data/library/.state/nixarr";

    vpn = {
      enable = false;
      # wgConf = blahhh
    };

    transmission = {
      enable = true;
      vpn.enable = false;
      peerPort = 50000;
    };

    jellyfin = {
      enable = true;
    };

    prowlarr = {
      enable = true;
      settings-sync.enable-nixarr-apps = true;
    };

    sonarr = {
      enable = true;
      settings-sync.transmission.enable = true;
    };

    radarr = {
      enable = true;
      settings-sync.transmission.enable = true;
    };

    exporters.enable = false;

  };

  services.prowlarr.settings.auth = {
    required = "DisabledForLocalAddresses";
    trustCgnatIpAddresses = true;
  };

  services.sonarr.settings.auth = {
    required = "DisabledForLocalAddresses";
    trustCgnatIpAddresses = true;
  };

  services.radarr.settings.auth = {
    required = "DisabledForLocalAddresses";
    trustCgnatIpAddresses = true;
  };

}
