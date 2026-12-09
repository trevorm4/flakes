{
  description = "Personal Nix packages";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs = { self, nixpkgs }:
    let
      systems = [ "x86_64-linux" ];
      forAllSystems = nixpkgs.lib.genAttrs systems;
    in
    {
      packages = forAllSystems (system:
        let
          pkgs = nixpkgs.legacyPackages.${system};
        in
        {
          exiled-exchange-2 = pkgs.callPackage ./pkgs/exiled-exchange-2.nix { };
          default = self.packages.${system}.exiled-exchange-2;
        });

      overlays.default = final: _: {
        exiled-exchange-2 = final.callPackage ./pkgs/exiled-exchange-2.nix { };
      };
    };
}
