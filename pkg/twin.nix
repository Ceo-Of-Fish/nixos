{ pkgs, ... }:

let
  twin = pkgs.stdenv.mkDerivation {
    pname = "twin";
    version = "1.0.0";

    src = pkgs.fetchFromGitHub {
      owner = "cosmos72";
      repo = "twin";
      rev = "4cec2faf98c0a488d20536889f41e57a9421c225";
      hash = "sha256-k8pYGNfIfVf+oQbivYTkiQtJzeXX0ftrArVV8SEOAH0=";
    };

    nativeBuildInputs = [ pkgs.pkg-config ];

    buildInputs = with pkgs; [
      ncurses
      zlib
      libX11
      libXft
    ];
  };
in
{
  environment.systemPackages = [ twin ];
}
