{ inputs, config, secretFiles, domain, ... }: {

  imports = [ inputs.pocket-id-nixos.nixosModules.default ];

  age.secrets.pocket_id_key.file = secretFiles.pocket_id_key;
  age.secrets.pocket_id_api.file = secretFiles.pocket_id_api;

  services.pocket-id = {
    enable = true;
    settings.APP_URL = "https://keyring.${domain}";
    credentials = {
      ENCRYPTION_KEY = config.age.secrets.pocket_id_key.path;
      STATIC_API_KEY = config.age.secrets.pocket_id_key.path;
    };
  };

  services.pocket-id-auth = {
    enable = true;

    # clients.immich = {
    #   name = "Immich";
    #   redirectUris = [ "https://immich.example.com/auth/login" ];
    #   secretFile = "/run/secrets/grafana/OIDC_CLIENT_SECRET";
    #   customClaims.immich_role = "user"; # → group immich-users, client restricted to it
    # };

    # appConfig = {
    #   smtpHost = "127.0.0.1";
    #   smtpPort = "25";
    #   smtpFrom = "auth@example.com";
    # };

  };

}
