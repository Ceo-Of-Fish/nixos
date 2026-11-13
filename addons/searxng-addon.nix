{ lib, buildPythonPackage, fetchFromGitHub, setuptools, flask, itsdangerous, pyyaml, ...  }:

buildPythonPackage {
  pname = "searxng-ai-overview";
  version = "0.1.0";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "jacobabahn";
    repo = "ai-overview-searxng";
    rev = "7b43056601e2d642b7e9b6c4ea484a41aea24925"; # change before updating
    hash = "sha256-w4Q+Fj0+psk4eRNNsAPRC4xznLOSIilA2hLZOeA1y50="; 
  };
  build-system = [ setuptools ];
  propagatedBuildInputs = [
    flask
    itsdangerous
    pyyaml
  ];  
/*
Command to run to get hash:
nix store prefetch-file --unpack --json \
  https://github.com/jacobabahn/ai-overview-searxng/archive/COMMIT.tar.gz 
 Change commit with the rev avbove
*/

  # Add build-system and runtime dependencies required by the repo's pyproject.toml.
  # Use `nix build` to identify anything missing.
  doCheck = false;
}
