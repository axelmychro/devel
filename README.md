# Devel

Shared check, formatter, and dev shell by [git-hooks.nix](https://github.com/cachix/git-hooks.nix).

## Usage

Add `devel` as an input in another `flake.nix`:

```nix
# mini.flake.nix
{
  inputs.devel.url = "github:axelmychro/devel";

  outputs =
    { self, devel }:
    let
      dev = devel.lib.mkDevel { src = ./.; };
    in
    {
      inherit (dev) checks formatter devShells;
    };
}
```

Enable more built-in hooks:

```nix
# mini.flake.nix
{
  inputs.devel.url = "github:axelmychro/devel";

  outputs =
    { self, devel }:
    let
      dev = devel.lib.mkDevel {
        src = self;
        extra_hooks = {
          prettier.enable = true;
          stylua.enable = true;
        };
      };
    in
    {
      inherit (dev) checks formatter devShells;
    };
}
```

Custom hooks:

```nix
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

        extra_hooks.qmlformat = {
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
    in
    {
      inherit (dev) checks formatter devShells;
    };
}
```
