{ inputs, config, secretFiles, domain, ... }: {

  age.secrets = {
    pocket_id_key.file = secretFiles.pocket_id_key;
    pocket_id_api.file = secretFiles.pocket_id_api;
  };

  services.pocket-id = {
    enable = true;
    settings.APP_URL = "https://keyring.${domain}";
    credentials = {
      ENCRYPTION_KEY = config.age.secrets.pocket_id_key.path;
      STATIC_API_KEY = config.age.secrets.pocket_id_api.path;
    };
  };

}
