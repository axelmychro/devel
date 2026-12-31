# mini.flake.nix
{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.11";
    devel.url = "github:axelmychro/devel";
  };

  outputs =
    {
      self,
      devel,
      nixpkgs,
    }:
    let
      dev = devel.lib.mkDevel {
        src = self;

        extra_hooks = {
          prettier.enable = true;
          stylua.enable = true;

          qmlformat = {
            enable = true;

            name = "qmlformat";
            entry =
              let
                pkgs = nixpkgs.legacyPackages.x86_64-linux;
              in
              "${pkgs.kdePackages.qtdeclarative}/bin/qmlformat -i";
            files = "\\.qml$";
          };
        };
      };
    in
    {
      inherit (dev) checks formatter devShells;
    };
}
