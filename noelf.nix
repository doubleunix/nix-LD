{ lib
, stdenv
, nasm
, gnumake
, noelf-src
}:

stdenv.mkDerivation {

  pname = "noelf";

  version = "unstable";

  src = noelf-src;

  nativeBuildInputs = [ nasm gnumake ];

  propagatedBuildInputs = [ LD ];

  buildPhase = ''
    make
  '';

  installPhase = ''
    mkdir -pv $out/bin

    cp -v $src/bin/LD        $out/bin/LD
    cp -v $src/bin/mkdir.bin $out/bin/mkdir.bin
    cp -v $src/bin/rmdir.bin $out/bin/rmdir.bin

    cat > $out/bin/LD-mkdir << EOF
    #!/usr/bin/env bash
    $out/bin/LD $out/bin/mkdir.bin
    EOF

    cat > $out/bin/LD-rmdir << EOF
    #!/usr/bin/env bash
    $out/bin/LD $out/bin/rmdir.bin
    EOF

    chmod +x $out/bin/LD-mkdir
    chmod +x $out/bin/LD-rmdir
  '';

  meta = with lib; {
    description = "A ld for raw machine code, just like the L||D intended";
    platforms = platforms.linux;
  };
}
