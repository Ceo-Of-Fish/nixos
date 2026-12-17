{ pkgs, lib, config, ... }:
let
  sources = import ../npins;

  twin = pkgs.stdenv.mkDerivation {
    pname = "twin";
    version = "1.0.0";
    src = sources.twin;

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
  options.environment.twin.enable =
    lib.mkEnableOption "twin tui";
  config = lib.mkIf config.environment.twin.enable {
    environment.systemPackages = [ twin ];
  };
}

