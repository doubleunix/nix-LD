{
  description = "Hell.o Wor.LD";

  inputs = {

    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

    LD-src       = { url = "github:hello-corporation/LD"; flake = false; };
    LD-mkdir-src = { url = "github:hello-corporation/LD-mkdir"; flake = false; };
    LD-rmdir-src = { url = "github:hello-corporation/LD-rmdir"; flake = false; };

  };

  outputs = { self, nixpkgs, LD-src, LD-mkdir-src, LD-rmdir-src, ... }:

  let

    system = "x86_64-linux";

    overlay = (final: prev: with prev; rec {
      LD       = prev.callPackage ./LD.nix { inherit LD-src; };
      LD-mkdir = prev.callPackage ./LD-mkdir.nix { inherit LD LD-mkdir-src; };
      LD-rmdir = prev.callPackage ./LD-rmdir.nix { inherit LD LD-rmdir-src; };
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
        LD-rmdir
      ;
    };

    overlays.default = overlay;

  };
}
