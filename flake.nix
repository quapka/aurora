{
  description = "Aurora";
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    # NOTE: Use also older version of Nixpkgs with OpenSSL version 3.2
    oldNixpkgs.url = "github:NixOS/nixpkgs/ab7b6889ae9d484eed2876868209e33eb262511d";
  };

  outputs =
    {
      self,
      nixpkgs,
      oldNixpkgs,
      ...
    }@inputs:
    let
      system = "x86_64-linux";
      overlays = [ ];
      pkgs = import nixpkgs { inherit system overlays; };
      oldPkgs = import oldNixpkgs { inherit system overlays; };
    in
    {
      devShells.${system}.default = pkgs.mkShell {
        packages = with pkgs; [
          rustc
          cargo
          pkg-config
          oldPkgs.openssl_3_2
          clang
        ];
        # NOTE expose libclang.so
        LIBCLANG_PATH = with pkgs; "${llvmPackages.libclang.lib}/lib";
      };
    };
}
