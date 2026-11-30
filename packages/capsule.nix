{
  lib,
  appimageTools,
  fetchurl,
}:

let
  pname = "getcapsule";
  version = "0.5.5";

  src = fetchurl {
    url = "https://github.com/getcapsule/desktop/releases/download/v${version}/capsule_${version}_amd64.AppImage";
#    hash = lib.fakeHash;
    hash = "sha256-J9DGxNB5fFIJKb1DegemA7E2aXRBHZn9C3o33hSpU3U=";
  };

  appimageContents = appimageTools.extract {
    inherit pname version src;
  };
in
appimageTools.wrapType2 {
  inherit pname version src;
  extraPkgs = pkgs: [
    pkgs.libgpg-error
  ];
meta = {
    description = "Capsule desktop app";
    homepage = "https://github.com/getcapsule/desktop";
    license = lib.licenses.GPL3.0; # check the repo's actual license
    platforms = [ "x86_64-linux" ];
    mainProgram = pname;
  };
}
