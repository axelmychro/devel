{
  description = "Development options and configurations.";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    git-hooks.url = "github:cachix/git-hooks.nix";
  };

  outputs =
    {
      self,
      nixpkgs,
      git-hooks,
    }:
    let
      system_architecture = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system_architecture};
      mkDevel =
        {
          src,
          extra_hooks ? { },
        }:
        let
          check = git-hooks.lib.${system_architecture}.run {
            inherit src;
            hooks = nixpkgs.lib.mkMerge [
              {
                deadnix.enable = true;
                nixfmt.enable = true;
                statix.enable = true;
              }
              extra_hooks
            ];
          };
        in
        {
          # Run the hooks in a sandbox with `nix flake check`.
          checks.${system_architecture}.pre-commit-check = check;

          # Run the hooks with `nix fmt`.
          formatter.${system_architecture} = check.formatter;

          # Enter a development shell with `nix develop`.
          # The hooks will be installed automatically.
          # Or run pre-commit manually with `nix develop -c pre-commit run --all-files`
          devShells.${system_architecture}.default =
            let
              inherit (check) shellHook enabledPackages;
            in
            pkgs.mkShell {
              inherit shellHook;
              buildInputs = enabledPackages;
            };
        };
      devel = mkDevel { src = self; };
    in
    {
      lib = { inherit mkDevel; };
      inherit (devel) checks formatter devShells;
    };
}
