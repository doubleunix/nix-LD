{ lib
, stdenv
, nasm
, gnumake
, LD
, LD-mkdir-src
}:

stdenv.mkDerivation {

  pname = "LD-mkdir";

  version = "unstable";

  src = LD-mkdir-src;

  nativeBuildInputs = [ nasm gnumake ];

  propagatedBuildInputs = [ LD ];

  buildPhase = ''
    make
  '';

  installPhase = ''
    mkdir -pv $out/bin

    cp -v mkdir.bin $out/bin/mkdir.bin

    cat > $out/bin/LD-mkdir << EOF
    #!/usr/bin/env bash
    ${LD}/bin/LD $out/bin/mkdir.bin
    EOF
    chmod +x $out/bin/LD-mkdir

    echo '#!/usr/bin/env LD' > $out/bin/LD#mkdir
    cat mkdir.bin >> $out/bin/LD#mkdir
    chmod +x $out/bin/LD#mkdir
  '';
  meta = with lib; {
    description = "Finally! A mkdir implementation without the overhead of ELF";
    platforms = platforms.linux;
  };
}
