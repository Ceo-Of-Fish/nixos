{ config, pkgs, ... }:
let
  sources = import ../npins;
in
{
  imports = [
    (sources.helium-browser + "/modules/nixos")
  ];

  programs.helium = {
    enable = true;

    # Optional: override the package
    # package = pkgs.helium;

    flags = [
      "--ozone-platform-hint=auto"
      "--force-dark-mode"
      "--enable-features=WebContentsForceDark"
    ];

    # Written to /etc/chromium/policies/managed/helium-nixos.json & /etc/helium/policies/managed/ 
    policies = {
      "ShowHomeButton" = true;
      "HomePageLocation" = ["https://hister.tyson.land"];
      "HomepageIsNewTabPage" = false;
      "RestoreOnStartup" = 4;
      "RestoreOnStartupURLs" = "https://hister.tyson.land";

      "DefaultSearchProviderEnabled" = true;
      "DefaultSearchProviderName" = "Searxng";
      "DefaultSearchProviderKeyword" = "Searxng";
      "DefaultSearchProviderSearchURL" = "http://127.0.0.1:8888/?q={searchTerms}";
      # Sign-in, sync, saved passwords, and form autofill
      "BrowserSignin" = 0;
      "SyncDisabled" = true;
      "PasswordManagerEnabled" = false;
      "AutofillAddressEnabled" = false;
      "AutofillCreditCardEnabled" = false;

      # Suggestions and site permissions
      "SearchSuggestEnabled" = false;
      "DefaultNotificationsSetting" = 2;
      "DefaultGeolocationSetting" = 2;

      # Disable Chromium usage metrics reporting
      "MetricsReportingEnabled" = false;
    };
  };
}
