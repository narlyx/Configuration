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
        "toolkit.theme" = "system";
        "browser.tabs.inTitlebar" = 0;

        "privacy.sanitize.sanitizeOnShutdown" = false;
        "webgl.disabled" = false;
        "privacy.resistFingerprinting" = false;
        "network.cookie.lifetimePolicy" = 0;
        "privacy.clearOnShutdown.history" = false;
        "privacy.clearOnShutdown.cookies" = false;
        "privacy.clearOnShutdown.cache" = false;
        "privacy.clearOnShutdown.sessions" = false;
        "privacy.clearOnShutdown.formdata" = false;
        "privacy.clearOnShutdown.downloads" = false;
        "privacy.clearOnShutdown.offlineApps" = false;
        "privacy.clearOnShutdown.siteSettings" = false;
        "privacy.clearOnShutdown_v2.cookiesAndStorage" = false;
        "privacy.clearOnShutdown_v2.historyFormDataAndDownloads" = false;
        "privacy.clearOnShutdown_v2.browsingHistoryAndDownloads" = false;
        "privacy.clearOnShutdown_v2.cache" = false;
        "privacy.clearOnShutdown_v2.sessions" = false;
        "privacy.clearOnShutdown_v2.siteSettings" = false;
      };
    };
  };
}
