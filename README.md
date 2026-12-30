# Devel

Shared check, formatter, and dev shell.

## Usage

Add `devel` as an input in another `flake.nix`:

```nix
# mini.flake.nix
{
  inputs.devel.url = "github:axelmychro/devel";

  outputs =
    { devel }:
    let
      dev = devel.lib.mkDevel { src = ./.; };
    in
    {
      inherit (dev) checks formatter devShells;
    };
}
```
