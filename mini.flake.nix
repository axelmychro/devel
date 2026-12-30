# mini.flake.nix
{
  inputs.devel.url = "github:axelmychro/devel";

  outputs =
    { self, devel }:
    let
      dev = devel.lib.mkDevel { src = self; };
    in
    {
      inherit (dev) checks formatter devShells;
    };
}
