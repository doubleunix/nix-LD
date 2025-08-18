{
  description = "Hell.o Wor.LD";

  inputs = {

    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

    noelf-src = { url = "github:hello-corporation/noelf"; flake = false; };

  };

  outputs = { self, nixpkgs, noelf-src, ... }:

  let

    system = "x86_64-linux";

    overlay = (final: prev: with prev; rec {
      noelf = prev.callPackage ./noelf.nix { inherit noelf-src; };
    });

    pkgs = import nixpkgs {
      inherit system;
      overlays = [ overlay ];
      config.allowUnfree = true;
    };

  in {

    packages.${system} = with pkgs; rec {
      inherit (pkgs)
        noelf
      ;
    };

    overlays.default = overlay;

  };
}
