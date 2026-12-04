#!/usr/bin/env bash

STAMP=/home/.timestamp
echo "checking if timestamp is correct(only imporant for upgrade)"
# Refuse symlinks so the script won't change or write to an unexpected target.
if [[ -L "$STAMP" ]]; then
    printf 'Error: %s is a symlink; refusing to use it.\n' "$STAMP" >&2
    exit 1
fi

now=$(date +%s) || exit 1

if [[ ! -e "$STAMP" ]]; then
    doas install -m 0777 /dev/null "$STAMP" || {
        echo "Could not create $STAMP"
        exit 1
    }
    printf '%s\n' "$now" > "$STAMP" || {
        echo "Could not write to $STAMP"
        exit 1
    }
    saved=$now
else
    doas chmod 0777 "$STAMP" || {
        echo "Could not chmod $STAMP"
        exit 1
    }

    if ! IFS= read -r saved < "$STAMP" || [[ ! "$saved" =~ ^[0-9]+$ ]]; then
        echo "Timestamp is missing or invalid; resetting it."
        printf '%s\n' "$now" > "$STAMP" || exit 1
        saved=$now
    fi
fi
echo "Timestamp is correct, now pulling npins from nix repo and running 'doas npins -d /etc/nixos/npins/ update'"
if nix-shell -p npins --quiet --run 'doas npins -d /etc/nixos/npins/ update'
    then
    now=$(date +%s) || exit 1
    printf '%s\n' "$now" > "$STAMP" || {
    echo "Pins updated, but could not update $STAMP"
    exit 1
    }
else
    echo "Pins update failed; timestamp was not changed."
fi
