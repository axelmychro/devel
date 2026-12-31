#!/usr/bin/env -S just --justfile

[group('check')]
check-flake:
    just --fmt
    nix fmt
    nix flake check

[group('dev')]
stage-changes:
    git reset
    git add --all

[group('update')]
update-flake:
    nix flake update
    just stage-changes
