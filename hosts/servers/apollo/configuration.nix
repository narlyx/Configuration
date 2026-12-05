{ pkgs, inputs, config, servers, secretFiles, domain, ... }: {

  imports = [
    ./hardware-configuration.nix
    inputs.mydia.nixosModules.default
  ];

  age.secrets = {
    mydia_secret.file = secretFiles.mydia_secret;
  };

  fileSystems."/mnt/data" = {
    device = "192.168.0.159:/data";
    fsType = "nfs";
    neededForBoot = false;
    options = [
      "rw"
      "nfsvers=4"
      "_netdev"
      "nofail"
    ];
  };

  services.mydia = {
    enable = true;
    package = inputs.mydia.packages.${pkgs.stdenv.hostPlatform.system}.default;
    host = "0.0.0.0";
    port = 4000;
    secretKeyBaseFile = config.age.secrets.mydia_secret.path;
    mediaLibraries = [ "/mnt/data/media/movies" "/mnt/media/tv" ];
  };

  system.stateVersion = "25.11";

}
