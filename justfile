#!/usr/bin/env -S just --justfile

check-flake:
    just --fmt
    just stage-changes
    nix fmt
    nix flake check
    just stage-changes
stage-changes:
    git reset
    git add --all
update-flake:
    nix flake update
    just stage-changes
