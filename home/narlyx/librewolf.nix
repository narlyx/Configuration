{ pkgs, ... }: {
  programs.librewolf = {
    enable = true;
    profiles.default = {
      isDefault = true;
      extensions.packages = with pkgs.nur.repos.rycee.firefox-addons; [
        ublock-origin
        bitwarden
        sponsorblock
      ];
      settings = {
        "privacy.resistFingerprinting" = false;
        "webgl.disabled" = false;
        "browser.tabs.inTitlebar" = 0;
        "toolkit.theme" = "system";
        "privacy.clearHistory.cookiesAndStorage" = false;
        "browser.tabs.inTitlebar" = 0;
      };
    };
  };
}
