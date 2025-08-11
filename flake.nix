{
  description = "Hell.o Wor.LD";

  inputs = {

    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

    LD-src = {
      url = "github:hello-corporation/LD";
      flake = false;
    };

    LD-mkdir-src = {
      url = "github:hello-corporation/LD-mkdir";
      flake = false;
    };

  };

  outputs = { self, nixpkgs, LD-src, LD-mkdir-src, ... }:

  let

    system = "x86_64-linux";

    overlay = (final: prev: with prev; rec {
      LD       = prev.callPackage ./LD.nix { inherit LD-src; };
      LD-mkdir = prev.callPackage ./LD-mkdir.nix { inherit LD LD-mkdir-src; };
    });

    pkgs = import nixpkgs {
      inherit system;
      overlays = [ overlay ];
      config.allowUnfree = true;
    };

  in {

    packages.${system} = with pkgs; rec {
      inherit (pkgs)
        LD
        LD-mkdir
      ;
    };

    overlays.default = overlay;

  };
}
