{ lib
, stdenv
, nasm
, gnumake
, LD-src
}:

stdenv.mkDerivation {

  pname = "LD";
  version = "unstable";
  src = LD-src;

  nativeBuildInputs = [ nasm gnumake ];
  buildPhase = ''
    make
  '';

  installPhase = ''
    mkdir -pv "$out/bin"
    cp -v LD "$out/bin"
  '';

  meta = with lib; {
    description = "An ld for raw machine code, just like the L||D intended";
    platforms = platforms.linux;
  };
}
