{ inputs, pkgs, config, ... }:

let
  rattyPkg = ratty.packages.${pkgs.system}.default; # use your flake input name

  rattyWithLibs = pkgs.symlinkJoin {
    name = "ratty-with-libraries";
    paths = [ rattyPkg ];
    nativeBuildInputs = [ pkgs.makeWrapper ];

    postBuild = ''
      rm -f $out/bin/ratty
      makeWrapper ${pkgs.lib.getExe rattyPkg} $out/bin/ratty \
        --prefix LD_LIBRARY_PATH : "${pkgs.lib.makeLibraryPath (with pkgs; [
          libxkbcommon
          libGL
          wayland
          xorg.libX11
          xorg.libXcursor
          xorg.libXrandr
          xorg.libXi
        ])}:/run/opengl-driver/lib"
    '';
  };
in {
  # Use this wherever you install/configure Ratty:
  environment.systemPackages = [ rattyWithLibs ];
}
