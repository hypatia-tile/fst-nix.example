{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixpkgs-unstable";
    flake-utils.url = "github:numtide/flake-utils";
    nur.url = "github:nix-community/NUR";
  };
  outputs =
    { nixpkgs
    , flake-utils
    , nur
    , ...
    }:
    flake-utils.lib.eachDefaultSystem (
      system:
      let
        # Do not use `outputs.overlay`, which is now deprecated while remain for backward compatibility.
        overlays = [ nur.overlay ];
        pkgs = import nixpkgs { inherit system overlays; };
      in
      {
        packages = {
          default = pkgs.nur.repos.mic92.hello-nur;
        };
      }
    );
}
