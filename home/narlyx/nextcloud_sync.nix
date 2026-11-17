{ pkgs, ... }: {

  home.packages = with pkgs; [ nextcloud-client ];

  xdg.configFile = {

    "Nextcloud/sync-exclude.lst".text = ''
      *.tmp
      *.bak
      *.DS_Store
      *.directory
      *.desktop
      trash:/*
      Downloads
      Documents
      Music
      Pictures
      Videos
      Home
    '';

  };

}
