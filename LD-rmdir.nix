{ lib
, stdenv
, nasm
, gnumake
, LD
, LD-rmdir-src
}:

stdenv.mkDerivation {

  pname = "LD-rmdir";

  version = "unstable";

  src = LD-rmdir-src;

  nativeBuildInputs = [ nasm gnumake ];

  propagatedBuildInputs = [ LD ];

  buildPhase = ''
    make
  '';

  installPhase = ''
    mkdir -pv $out/bin

    cp -v rmdir.bin $out/bin/rmdir.bin

    cat > $out/bin/LD-rmdir << EOF
    #!/usr/bin/env bash
    ${LD}/bin/LD $out/bin/rmdir.bin
    EOF
    chmod +x $out/bin/LD-rmdir
  '';
  meta = with lib; {
    description = "Finally! A rmdir implementation without the overhead of ELF";
    platforms = platforms.linux;
  };
}
