{ pkgs }:

let
  source = (import ../npins).firefox-nightly;

  versions =
    builtins.fromJSON (builtins.readFile (source + "/latest.json"));

  mozSystem =
    {
      "x86_64-linux" = "linux-x86_64";
      "aarch64-linux" = "linux-aarch64";
    }.${pkgs.stdenv.hostPlatform.system}
      or (throw "Firefox Nightly is not supported on ${pkgs.stdenv.hostPlatform.system}");

  nightly = versions.${mozSystem}.nightly;

  unwrapped = pkgs.callPackage
    (import (source + "/package.nix") {
      name = "Firefox Nightly";
      branch = "nightly";
      version = nightly.version;
      src = pkgs.fetchurl {
        inherit (nightly) url hash;
      };
    })
    { };
in
pkgs.wrapFirefox unwrapped {
  pname = "${unwrapped.binaryName}-bin";
}

