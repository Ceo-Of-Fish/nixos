#!/usr/bin/env bash
echo "Pulling npins from nixos repo and updating pins."
nix-shell -p npins --quiet --run 'doas npins -d /etc/nixos/npins/ update'
